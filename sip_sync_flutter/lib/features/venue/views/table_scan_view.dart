import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../../core/di/app_providers.dart';
import '../../../core/errors/error_mapper.dart';
import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_icons.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/app_controls.dart';
import '../../../core/widgets/app_loader.dart';
import '../../../core/widgets/back_fallback.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../table_qr_payload.dart';
import '../view_models/seated_table_view_model.dart';
import '../widgets/venue_chrome.dart';

/// Camera screen that reads a table sticker and seats the customer there.
class TableScanView extends ConsumerStatefulWidget {
  const TableScanView({super.key, this.changing = false, this.buildingId});

  /// True when opened from a venue page, so a successful scan announces
  /// the change with a snackbar.
  final bool changing;

  /// Venue the customer was viewing. A scan of that same venue returns
  /// there; any other venue opens its own page.
  final String? buildingId;

  @override
  ConsumerState<TableScanView> createState() => _TableScanViewState();
}

class _TableScanViewState extends ConsumerState<TableScanView>
    with WidgetsBindingObserver {
  final _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.normal,
    facing: CameraFacing.back,
  );
  var _handling = false;
  String? _error;

  /// The code that just failed. The camera still points at it, so without a
  /// pause it would be read and refused many times a second.
  String? _refused;
  DateTime? _refusedAt;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the settings, where camera access may have been allowed.
    if (state == AppLifecycleState.resumed && _controller.value.error != null) {
      _startCamera();
    }
  }

  /// A failed start shows its own message and retry, so nothing is thrown.
  Future<void> _startCamera() async {
    if (!mounted || _controller.value.isStarting) {
      return;
    }
    try {
      await _controller.start();
    } on MobileScannerException catch (_) {}
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  Future<void> _onDetect(BarcodeCapture capture) async {
    if (_handling) {
      return;
    }
    String? raw;
    TableQrPayload? payload;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value == null || value.isEmpty) {
        continue;
      }
      raw = value;
      payload = TableQrPayload.tryParse(value);
      // A menu or Wi-Fi code beside the sticker must not hide it.
      if (payload != null) {
        break;
      }
    }
    if (raw == null) {
      return;
    }
    final refusedAt = _refusedAt;
    if (raw == _refused &&
        refusedAt != null &&
        DateTime.now().difference(refusedAt) < const Duration(seconds: 3)) {
      return;
    }

    final l10n = AppLocalizations.of(context)!;
    if (payload == null) {
      // Nothing to ask the server, so the camera keeps running.
      _refuse(raw, l10n.tableScanInvalid);
      return;
    }

    setState(() {
      _handling = true;
      _error = null;
    });
    try {
      await _controller.stop();
      final seated = await ref
          .read(customerDiscoveryRepositoryProvider)
          .resolveTable(
            buildingId: payload.buildingId,
            tableId: payload.tableId,
            number: payload.number,
          );
      if (!mounted) {
        return;
      }
      ref
          .read(seatedTableProvider.notifier)
          .sit(seated, announce: widget.changing);
      final sameVenue =
          widget.buildingId != null &&
          widget.buildingId == seated.buildingId.uuid;
      if (sameVenue && context.canPop()) {
        context.pop();
        return;
      }
      VenueRoute(id: seated.buildingId.uuid).go(context);
    } catch (error) {
      if (!mounted) {
        return;
      }
      _refuse(raw, _message(l10n, error));
      await _startCamera();
    }
  }

  String _message(AppLocalizations l10n, Object error) {
    if (error is BuildingException &&
        error.code == BuildingErrorCode.notFound) {
      return l10n.tableScanUnknown;
    }
    return lookupError(l10n, mapError(error).l10nKey);
  }

  void _refuse(String raw, String message) {
    _refused = raw;
    _refusedAt = DateTime.now();
    setState(() {
      _handling = false;
      _error = message;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final text = Theme.of(context).textTheme;
    final seated = widget.changing && ref.watch(seatedTableProvider) != null;
    return BackFallback(
      onBack: () => goToVisitParent(context, buildingId: widget.buildingId),
      child: Scaffold(
        backgroundColor: AppColors.ink,
        body: Stack(
          fit: StackFit.expand,
          children: [
            MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
              errorBuilder: (context, error) {
                return ColoredBox(
                  color: AppColors.ink,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.xl),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.tableScanCamera,
                            textAlign: TextAlign.center,
                            style: text.bodyLarge?.copyWith(
                              color: AppColors.paper,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          AppTonalButton(
                            label: l10n.retry,
                            icon: AppIcons.refresh,
                            expand: false,
                            onPressed: _startCamera,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppBreakpoints.pageMax,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      children: [
                        VenueBackButton(
                          buildingId: widget.buildingId,
                          color: AppColors.paper,
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            seated ? l10n.changeTable : l10n.scanTable,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: text.titleLarge?.copyWith(
                              color: AppColors.paper,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: AppBreakpoints.formMax,
                    ),
                    child: Material(
                      color: AppColors.paper,
                      borderRadius: BorderRadius.circular(AppRadii.lg),
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (_handling)
                              const SizedBox(
                                width: 24,
                                height: 24,
                                child: AppBusyIndicator(),
                              )
                            else
                              const Icon(
                                AppIcons.qrScan,
                                color: AppColors.apricot,
                              ),
                            const SizedBox(height: AppSpacing.sm),
                            Text(
                              l10n.scanTableHint,
                              textAlign: TextAlign.center,
                              style: text.bodyMedium,
                            ),
                            if (_error != null) ...[
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                _error!,
                                textAlign: TextAlign.center,
                                style: text.bodyMedium?.copyWith(
                                  color: AppColors.rose,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
