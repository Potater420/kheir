import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/error/failure.dart';
import '../../../../../core/utils/results.dart';
import '../../../domain/entities/app_notification.dart';
import '../../../domain/usecases/notification_usecases.dart';

part 'notifications_state.dart';

/// One instance for the whole app (registered in the DI container), because
/// the bell on Home and the notifications screen share it.
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit({
    required this._getNotifications,
    required this._markRead,
    required this._markAllRead,
    required this._dismiss,
  }) : super(const NotificationsState());

  final GetNotifications _getNotifications;
  final MarkNotificationRead _markRead;
  final MarkAllNotificationsRead _markAllRead;
  final DismissNotification _dismiss;

  /// Push messages received on this phone. Until the backend serves the
  /// notifications list, they are kept here and shown above the loaded ones.
  final List<AppNotification> _local = [];

  /// Signed out: forget everything kept for this person.
  void reset() {
    _local.clear();
    emit(const NotificationsState());
  }

  Future<void> load() async {
    if (state.status == NotificationsStatus.failure) {
      emit(const NotificationsState());
    }
    final result = await _getNotifications();
    if (isClosed) return;

    switch (result) {
      case Success(:final value):
        emit(
          NotificationsState(
            status: NotificationsStatus.loaded,
            items: [..._local, ...value],
          ),
        );
      case Err(:final failure):
        emit(
          NotificationsState(
            status: NotificationsStatus.failure,
            failure: failure,
          ),
        );
    }
  }

  /// Adds a notification that arrived by push.
  void addLocal(AppNotification notification) {
    _local.insert(0, notification);
    emit(
      NotificationsState(
        status: NotificationsStatus.loaded,
        items: [notification, ...state.items],
      ),
    );
  }

  // The three actions below update the screen first, then tell the server.

  Future<void> markRead(String id) async {
    for (var index = 0; index < _local.length; index++) {
      if (_local[index].id == id) {
        _local[index] = _local[index].copyWith(isRead: true);
      }
    }
    emit(
      NotificationsState(
        status: state.status,
        items: [
          for (final item in state.items)
            item.id == id ? item.copyWith(isRead: true) : item,
        ],
      ),
    );
    await _markRead(id);
  }

  Future<void> markAllRead() async {
    for (var index = 0; index < _local.length; index++) {
      _local[index] = _local[index].copyWith(isRead: true);
    }
    emit(
      NotificationsState(
        status: state.status,
        items: [for (final item in state.items) item.copyWith(isRead: true)],
      ),
    );
    await _markAllRead();
  }

  Future<void> dismiss(String id) async {
    _local.removeWhere((item) => item.id == id);
    emit(
      NotificationsState(
        status: state.status,
        items: state.items.where((item) => item.id != id).toList(),
      ),
    );
    await _dismiss(id);
  }
}
