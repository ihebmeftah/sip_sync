import 'package:sip_sync_server/src/buildings/strict_mode.dart';
import 'package:sip_sync_server/src/generated/protocol.dart';

import 'test_tools/serverpod_test_tools.dart';

/// Turns on strict item workflow for [building] with every step enabled, so
/// lines go picked, ready, served, then payed.
///
/// The venue must already be on a pack that includes strict mode.
Future<BuildingView> enableStrictMode(
  TestEndpoints endpoints,
  TestSessionBuilder ownerSession,
  BuildingView building,
) {
  return endpoints.building.update(
    ownerSession,
    BuildingUpdate(
      id: building.id,
      name: building.name,
      type: building.type,
      address: building.address,
      latitude: building.latitude,
      longitude: building.longitude,
      openingMinutes: building.openingMinutes,
      closingMinutes: building.closingMinutes,
      currencyCode: building.currencyCode,
      phoneNumber: building.phoneNumber,
      whatsapp: building.whatsapp,
      instagram: building.instagram,
      facebook: building.facebook,
      otherLinks: building.otherLinks,
      tableMultiOrder: building.tableMultiOrder,
      allowAppendingItemsToOrder: building.allowAppendingItemsToOrder,
      strictMode: true,
      strictModeSteps: defaultStrictModeSteps(),
    ),
  );
}
