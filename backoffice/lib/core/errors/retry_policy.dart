import 'package:sip_sync_client/sip_sync_client.dart';

/// Decides if a provider that failed to load is tried again on its own.
///
/// Riverpod's default tries ten times and reports "loading" meanwhile, so a
/// plain "not allowed" would show a spinner for about 40 seconds. Here only a
/// dropped connection gets one quick second chance. Every other failure, and a
/// request that already waited for its timeout, goes straight to the error
/// view, where the user can press retry.
Duration? appRetry(int retryCount, Object error) {
  if (retryCount > 0 || error is! ServerpodClientNetworkException) {
    return null;
  }
  if (error.message.startsWith('Request timed out')) {
    return null;
  }
  return const Duration(milliseconds: 600);
}
