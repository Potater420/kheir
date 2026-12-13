import 'dart:ui';

import '../../domain/entities/thank_you_message.dart';
import 'thanks_remote_datasource.dart';

/// Four made-up thank-you notes, kept in memory.
class MockThanksDataSource implements ThanksRemoteDataSource {
  const MockThanksDataSource();

  static List<ThankYouMessage>? _store;

  List<ThankYouMessage> get _items => _store ??= _seed();

  @override
  Future<List<ThankYouMessage>> getMessages() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return List.of(_items)..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<void> markRead(String id) async {
    final index = _items.indexWhere((item) => item.id == id);
    if (index != -1) _items[index] = _items[index].copyWith(isRead: true);
  }

  List<ThankYouMessage> _seed() {
    final ar = PlatformDispatcher.instance.locale.languageCode == 'ar';
    String t(String en, String arabic) => ar ? arabic : en;
    final now = DateTime.now();

    return [
      ThankYouMessage(
        id: 't1',
        caseId: '1',
        caseTitle: t('A better tomorrow for Am Ahmed', 'قلب سليم لعم أحمد'),
        fromName: t('Am Ahmed', 'عم أحمد'),
        role: ThankYouRole.beneficiary,
        donationId: 'DN-2048',
        message: t(
          'Thank you from the bottom of my heart. Because of people like '
              'you, my operation date is now set. I have not slept this '
              'peacefully in months. I will keep you in my prayers every '
              'day.',
          'شكرًا من قلبي. بفضل ناس زيك اتحدد معاد عمليتي. من شهور ما '
              'نمتش مرتاح زي دلوقتي. هفضل أدعيلك كل يوم.',
        ),
        createdAt: now.subtract(const Duration(hours: 3)),
      ),
      ThankYouMessage(
        id: 't2',
        caseId: '2',
        caseTitle: t('Treatment for little Salma', 'علاج سلمى الصغيرة'),
        fromName: t("Salma's mother", 'والدة سلمى'),
        role: ThankYouRole.family,
        message: t(
          'Salma finished her treatment, and she asked me to tell you she '
              'is drawing you a picture. You gave our home its smile back.',
          'سلمى خلصت علاجها، وطلبت مني أقولك إنها بترسملك صورة. إنت '
              'رجّعت الابتسامة لبيتنا.',
        ),
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      ThankYouMessage(
        id: 't3',
        caseId: '4',
        caseTitle: t(
          'Monthly food boxes for 40 families',
          'كراتين غذاء شهرية لـ40 أسرة',
        ),
        fromName: t('Hoda', 'هدى'),
        role: ThankYouRole.charity,
        message: t(
          'Forty boxes were packed this week, and every family received '
              'theirs on time. Your support was part of every one of them.',
          'الأسبوع ده اتجهزت 40 كرتونة ووصلت لكل أسرة في معادها. دعمك '
              'كان جزء من كل واحدة فيهم.',
        ),
        createdAt: now.subtract(const Duration(days: 4)),
        isRead: true,
      ),
      ThankYouMessage(
        id: 't4',
        caseId: '3',
        caseTitle: t(
          'School fees for three siblings',
          'مصاريف مدرسة لثلاثة إخوة',
        ),
        fromName: t('Mariam', 'مريم'),
        role: ThankYouRole.beneficiary,
        message: t(
          "I paid my brothers' first-term fees today. I felt proud for the "
              'first time in a long while. Thank you for believing in us.',
          'النهارده دفعت مصاريف الترم الأول لإخواتي. حسيت بفخر لأول مرة '
              'من زمان. شكرًا إنك صدقتنا.',
        ),
        createdAt: now.subtract(const Duration(days: 12)),
        isRead: true,
      ),
    ];
  }
}