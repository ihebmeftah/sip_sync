import 'package:sip_sync_client/sip_sync_client.dart';

import '../../core/errors/error_mapper.dart';
import '../../l10n/generated/app_localizations.dart';
import 'view_models/customer_order_view_model.dart';

/// Why an order was not sent and what the customer can do about it.
///
/// The shared messages only name the problem. Someone sitting at a table
/// needs the next step.
String orderFailureMessage(AppLocalizations l10n, Object error) {
  if (error is OrderUnanswered) {
    return l10n.orderFailedNoAnswer;
  }
  if (error is OrderException) {
    return switch (error.code) {
      OrderErrorCode.tableOccupied => l10n.orderFailedTable,
      OrderErrorCode.insufficientStock => l10n.orderFailedStock,
      OrderErrorCode.registerRequired => l10n.orderFailedRegister,
      OrderErrorCode.notFound => l10n.orderFailedGone,
      OrderErrorCode.invalidStatus => l10n.orderFailedClosed,
      _ => lookupError(l10n, mapError(error).l10nKey),
    };
  }
  return lookupError(l10n, mapError(error).l10nKey);
}
