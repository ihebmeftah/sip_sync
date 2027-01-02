import 'dart:async';

/// Keeps one server stream open for as long as the owner needs it.
///
/// A phone that sleeps or changes network drops its socket. The stream then
/// ends for good, so this opens it again, waiting a little longer after each
/// failure, and asks for what was missed.
class LiveFeed<T> {
  LiveFeed({required this.open, required this.onEvent, required this.resync});

  final Stream<T> Function() open;
  final void Function(T event) onEvent;

  /// Loads the current state after a break. A failure is ignored here: the
  /// next attempt asks again.
  final Future<void> Function() resync;

  static const _longestWait = Duration(seconds: 30);

  StreamSubscription<T>? _events;
  Timer? _retry;
  DateTime? _openedAt;
  var _failures = 0;
  var _closed = false;

  void start() {
    if (_closed) {
      return;
    }
    _openedAt = DateTime.now();
    _events = open().listen(
      (event) {
        _failures = 0;
        onEvent(event);
      },
      onError: (Object _, StackTrace _) => _dropped(),
      onDone: _dropped,
      cancelOnError: true,
    );
  }

  void _dropped() {
    if (_closed || _retry != null) {
      return;
    }
    final opened = _openedAt;
    if (opened != null &&
        DateTime.now().difference(opened) > const Duration(minutes: 1)) {
      // It worked for a while, so this is a new break, not the same one.
      _failures = 0;
    }
    final seconds = 2 << _failures;
    if (_failures < 4) {
      _failures++;
    }
    final wait = Duration(seconds: seconds);
    _retry = Timer(wait > _longestWait ? _longestWait : wait, () async {
      _retry = null;
      start();
      try {
        await resync();
      } catch (_) {}
    });
  }

  void close() {
    _closed = true;
    _retry?.cancel();
    _events?.cancel();
  }
}
