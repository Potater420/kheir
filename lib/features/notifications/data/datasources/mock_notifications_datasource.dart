import 'dart:ui';

import '../../domain/entities/app_notification.dart';
import 'notifications_remote_datasource.dart';

/// Four sample notifications kept in memory. Reads and dismissals last until
/// the app is closed.
class MockNotificationsDataSource implements NotificationsRemoteDataSource {
  const MockNotificationsDataSource();

  static List<AppNotification>? _store;

  List<AppNotification> get _items => _store ??= _seed();

  @override
  Future<List<AppNotification>> getNotifications() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return List.of(_items)..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> markRead(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) _items[index] = _items[index].copyWith(isRead: true);
  }

  @override
  Future<void> markAllRead() async {
    for (var index = 0; index < _items.length; index++) {
      _items[index] = _items[index].copyWith(isRead: true);
    }
  }

  @override
  Future<void> dismiss(String id) async {
    _items.removeWhere((item) => item.id == id);
  }

  List<AppNotification> _seed() {
    final ar = PlatformDispatcher.instance.locale.languageCode == 'ar';
    String t(String en, String arabic) => ar ? arabic : en;
    final now = DateTime.now();

    return [
      AppNotification(
        id: 'n1',
        type: NotificationType.donationConfirmed,
        title: t('Your donation was confirmed', 'تبرعك اتأكد استلامه'),
        body: t(
          'The charity confirmed receiving EGP 500 for Am Ahmed\'s case.',
          'الجمعية أكدت استلام 500 ج.م لحالة عم أحمد.',
        ),
        reference: 'DN-2048',
        createdAt: now.subtract(const Duration(minutes: 10)),
        donationId: 'DN-2048',
      ),
      AppNotification(
        id: 'n2',
        type: NotificationType.volunteerAccepted,
        title: t(
          'You were accepted for Kheir Bags',
          'تم قبولك في شنطة خير',
        ),
        body: t(
          'See you on 24 October at 10:00 AM in Nasr City.',
          'مستنيينك 24 أكتوبر الساعة 10:00 ص بمدينة نصر.',
        ),
        reference: 'VP-308',
        createdAt: now.subtract(const Duration(hours: 1)),
      ),
      AppNotification(
        id: 'n3',
        type: NotificationType.urgentCase,
        title: t(
          'An urgent case needs your support',
          'حالة عاجلة محتاجة لدعمك',
        ),
        body: t(
          'EGP 18,000 remaining to complete Am Ahmed\'s treatment.',
          'متبقي 18,000 ج.م ونكمّل علاج عم أحمد.',
        ),
        reference: t('Health • Cairo', 'صحة • القاهرة'),
        createdAt: now.subtract(const Duration(days: 1)),
        caseId: '1',
      ),
      AppNotification(
        id: 'n4',
        type: NotificationType.caseUpdate,
        title: t('Update on Am Ahmed\'s case', 'تحديث حالة عم أحمد'),
        body: t(
          'The medical report was reviewed by the charity team.',
          'تمت مراجعة التقرير الطبي بواسطة فريق الجمعية.',
        ),
        reference: 'C-1024',
        createdAt: now.subtract(const Duration(days: 5)),
        isRead: true,
        caseId: '1',
      ),
    ];
  }
}