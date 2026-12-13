part of 'thanks_cubit.dart';

enum ThanksStatus { loading, loaded, failure }

class ThanksState extends Equatable {
  const ThanksState({
    this.status = ThanksStatus.loading,
    this.items = const [],
    this.failure,
  });

  final ThanksStatus status;
  final List<ThankYouMessage> items;
  final Failure? failure;

  int get unreadCount => items.where((item) => !item.isRead).length;

  /// The newest message that was not opened yet.
  ThankYouMessage? get latestUnread =>
      items.where((item) => !item.isRead).firstOrNull;

  @override
  List<Object?> get props => [status, items, failure];
}