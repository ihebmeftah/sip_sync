import 'dart:async';

import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:sip_sync_client/sip_sync_client.dart';

import '../../core/di/app_session_store.dart';
import '../../core/errors/error_mapper.dart';

final serverUrl = getServerUrl();

/// Creates the client. [store] supplies the bearer token on each call.
Future<Client> createSipSyncClient(AppSessionStore store) async {
  final client =
      Client(
          await serverUrl,
          onFailedCall: (_, error, _) {
            // Without this an ended session fails on every screen, and the user
            // has no way out.
            if (isSessionRejected(error)) {
              unawaited(store.expire());
            }
          },
        )
        ..connectivityMonitor = FlutterConnectivityMonitor()
        ..authKeyProvider = store;
  return client;
}
