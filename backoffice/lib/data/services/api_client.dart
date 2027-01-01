import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../core/di/app_session_store.dart';

final serverUrl = getServerUrl();

/// Creates the client. [store] supplies the bearer token on each call.
Future<Client> createSipSyncClient(AppSessionStore store) async {
  final client = Client(await serverUrl)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authKeyProvider = store;
  return client;
}
