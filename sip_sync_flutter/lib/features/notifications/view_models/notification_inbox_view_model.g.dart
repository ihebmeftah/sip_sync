// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_inbox_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// The signed-in customer's alerts. A live stream inserts new rows and
/// raises [NotificationInboxState.unread] for the badge.

@ProviderFor(NotificationInbox)
final notificationInboxProvider = NotificationInboxProvider._();

/// The signed-in customer's alerts. A live stream inserts new rows and
/// raises [NotificationInboxState.unread] for the badge.
final class NotificationInboxProvider
    extends $AsyncNotifierProvider<NotificationInbox, NotificationInboxState> {
  /// The signed-in customer's alerts. A live stream inserts new rows and
  /// raises [NotificationInboxState.unread] for the badge.
  NotificationInboxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationInboxProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$notificationInboxHash();

  @$internal
  @override
  NotificationInbox create() => NotificationInbox();
}

String _$notificationInboxHash() => r'9bfe24e19b579cc14b3d472c3aa210877ac86aa0';

/// The signed-in customer's alerts. A live stream inserts new rows and
/// raises [NotificationInboxState.unread] for the badge.

abstract class _$NotificationInbox
    extends $AsyncNotifier<NotificationInboxState> {
  FutureOr<NotificationInboxState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<NotificationInboxState>, NotificationInboxState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<NotificationInboxState>,
                NotificationInboxState
              >,
              AsyncValue<NotificationInboxState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
