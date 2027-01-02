import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/access/floor_access.dart';
import '../../../core/errors/app_notice.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/di/app_providers.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/pack_locked_action.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../orders/view_models/order_draft_view_model.dart';
import '../../orders/view_models/orders_view_model.dart';
import '../table_qr_payload.dart';
import '../view_models/tables_view_model.dart';

/// Employee camera screen: scan a table sticker and continue to article pick.
class TableQrScanView extends ConsumerStatefulWidget {
  const TableQrScanView({super.key, required this.buildingId});

  final String buildingId;

  @override
  ConsumerState<TableQrScanView> createState() => _TableQrScanViewState();
}

class _TableQrScanViewState extends ConsumerState<TableQrScanView> {
  final _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
  );
  var _handling = false;

  /// Sticker being looked up, kept so a failed lookup can be tried again
  /// without scanning it a second time.
  TableQrPayload? _payload;
  Object? _failure;
  var _checking = false;

  late final AppLifecycleListener _lifecycle;
  var _wasHidden = false;

  @override
  void initState() {
    super.initState();
    // The scanner leaves this to whoever owns the controller. Without it the
    // preview stays frozen after the person switched to another app, or to the
    // settings to allow the camera.
    _lifecycle = AppLifecycleListener(
      onHide: () {
        _wasHidden = true;
        if (_controller.value.hasCameraPermission) {
          unawaited(_stopCamera());
        }
      },
      onResume: () {
        // The permission prompt also pauses the app but does not hide it.
        if (_wasHidden) {
          _wasHidden = false;
          unawaited(_startCamera());
        }
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _startCamera() async {
    final camera = _controller.value;
    if (_handling || camera.isStarting || camera.isRunning) {
      return;
    }
    try {
      await _controller.start();
    } catch (_) {
      // The controller state holds the reason, and the preview shows it.
    }
  }

  Future<void> _stopCamera() async {
    try {
      await _controller.stop();
    } catch (_) {
      // A camera that does not stop must not block the sticker just read.
    }
  }

  void _pickInstead() => TablesRoute(buildingId: widget.buildingId).go(context);

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handling) {
      return;
    }
    final rawValues = <String>[];
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.isNotEmpty) {
        rawValues.add(value);
      }
    }
    if (rawValues.isEmpty) {
      return;
    }
    final raw = rawValues.first;

    // Lock immediately so a held QR cannot fire snackbars repeatedly.
    _handling = true;
    final l10n = AppLocalizations.of(context)!;
    await _stopCamera();

    final payload = TableQrPayload.tryParse(raw);
    if (payload == null) {
      await _rejectAndClose(l10n.tableQrInvalid);
      return;
    }

    final expectedBuilding = UuidValue.fromString(widget.buildingId);
    if (payload.buildingId != expectedBuilding) {
      await _rejectAndClose(l10n.tableQrWrongBuilding);
      return;
    }

    final access = FloorAccess.fromSession(ref.read(appSessionStoreProvider));
    if (!access.canCreateOrders) {
      await _rejectAndClose(l10n.errorOrderPermissionDenied);
      return;
    }

    _payload = payload;
    await _lookUp();
  }

  /// Checks the sticker with the server. A dropped connection says so and
  /// offers a retry. It used to read as "no such table".
  Future<void> _lookUp() async {
    final payload = _payload;
    if (payload == null || _checking || !mounted) {
      return;
    }
    setState(() {
      _checking = true;
      _failure = null;
    });
    try {
      await _openTable(payload);
    } catch (error) {
      if (mounted) {
        setState(() => _failure = error);
      }
    } finally {
      if (mounted) {
        setState(() => _checking = false);
      }
    }
  }

  Future<void> _openTable(TableQrPayload payload) async {
    final l10n = AppLocalizations.of(context)!;
    // Asked fresh: the list on the tables screen may be filtered or old.
    final tables = await ref
        .read(tablesViewModelProvider(widget.buildingId).notifier)
        .listAllForExport();
    if (!mounted) {
      return;
    }
    VenueTableView? table;
    for (final candidate in tables) {
      if (candidate.id == payload.tableId) {
        table = candidate;
        break;
      }
    }

    if (table == null) {
      await _rejectAndClose(l10n.tableQrUnknownTable);
      return;
    }

    if (!table.isActive) {
      await _rejectAndClose(l10n.orderTableInactive);
      return;
    }

    final building = ref.read(buildingSelectionProvider);
    final multiOrder = building?.tableMultiOrder ?? false;
    final allowAppend = building?.allowAppendingItemsToOrder ?? true;
    final occupied = table.status == TableFloorStatus.occupied;

    if (occupied && !multiOrder) {
      // Neither a new order nor append is allowed → leave the scanner.
      if (!allowAppend) {
        await _rejectAndClose(l10n.orderAppendArticlesDisabled);
        return;
      }

      final openOrders = await ref
          .read(ordersViewModelProvider(widget.buildingId).notifier)
          .openOrdersForTable(table.id);
      final openOrder = openOrders.firstOrNull;
      if (openOrder == null) {
        await _rejectAndClose(l10n.orderTableOccupied);
        return;
      }

      if (!mounted) {
        return;
      }
      showAppSnackBar(
        context,
        l10n.tableQrScanSuccess(table.number),
        kind: AppNoticeKind.success,
      );
      ref
          .read(orderDraftViewModelProvider(widget.buildingId).notifier)
          .beginAppend(
            orderId: openOrder.id,
            tableId: table.id,
            tableNumber: table.number,
          );
      OrderCreateArticlesRoute(buildingId: widget.buildingId).go(context);
      return;
    }

    if (!mounted) {
      return;
    }
    showAppSnackBar(
      context,
      l10n.tableQrScanSuccess(table.number),
      kind: AppNoticeKind.success,
    );
    ref
        .read(orderDraftViewModelProvider(widget.buildingId).notifier)
        .startOnTable(id: table.id, number: table.number);
    OrderCreateArticlesRoute(buildingId: widget.buildingId).go(context);
  }

  /// Show one snackbar and leave the camera so the same QR cannot re-fire.
  Future<void> _rejectAndClose(String message) async {
    if (!mounted) {
      return;
    }
    showAppSnackBar(context, message, kind: AppNoticeKind.error);
    TablesRoute(buildingId: widget.buildingId).go(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    final qrLocked =
        ref.watch(buildingSelectionProvider)?.pack.tableQr == false;
    if (qrLocked) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.tableQrScanTitle),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () =>
                TablesRoute(buildingId: widget.buildingId).go(context),
          ),
        ),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: PackLockedAction(
                locked: true,
                child: AppSurfaceCard(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.qr_code_2_outlined,
                        size: 40,
                        color: scheme.primary,
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        l10n.errorPackFeatureQr,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(l10n.tableQrScanTitle),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () =>
              TablesRoute(buildingId: widget.buildingId).go(context),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error) => _CameraPanel(
              icon: Icons.no_photography_outlined,
              message:
                  error.errorCode == MobileScannerErrorCode.permissionDenied
                  ? l10n.tableQrCameraDenied
                  : l10n.tableQrCameraUnavailable,
              onRetry: _startCamera,
              onPickInstead: _pickInstead,
            ),
          ),
          if (_checking)
            ColoredBox(
              color: scheme.surface.withValues(alpha: 0.92),
              child: const AppScreenLoader(),
            )
          else if (_failure != null)
            _CameraPanel(
              icon: Icons.cloud_off_outlined,
              message: lookupError(l10n, mapError(_failure!).l10nKey),
              onRetry: _lookUp,
              onPickInstead: _pickInstead,
            ),
          ValueListenableBuilder(
            valueListenable: _controller,
            // "Point the camera" makes no sense once the camera is off.
            builder: (context, camera, hint) =>
                camera.error != null || _checking || _failure != null
                ? const SizedBox.shrink()
                : hint!,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: scheme.surface.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        l10n.tableQrScanHint,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Covers the preview when scanning cannot go on, with two ways forward.
class _CameraPanel extends StatelessWidget {
  const _CameraPanel({
    required this.icon,
    required this.message,
    required this.onRetry,
    required this.onPickInstead,
  });

  final IconData icon;
  final String message;
  final VoidCallback onRetry;
  final VoidCallback onPickInstead;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final scheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: scheme.surface,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 40, color: scheme.onSurfaceVariant),
                const SizedBox(height: AppSpacing.md),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppFilledButton(label: l10n.retry, onPressed: onRetry),
                const SizedBox(height: AppSpacing.sm),
                TextButton(
                  onPressed: onPickInstead,
                  child: Text(l10n.tableQrPickInstead),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
