import 'dart:ui';

import '../../../../core/error/failure.dart';
import '../../../../core/error/failure_exception.dart';
import '../../domain/entities/charity_case.dart';
import '../../domain/entities/impact_summary.dart';
import 'cases_remote_datasource.dart';

/// Fake data so the screens can be built before the backend has cases.
/// Like the real API will, it answers in the device language.
class MockCasesDataSource implements CasesRemoteDataSource {
  const MockCasesDataSource();

  Future<void> _latency() =>
      Future<void>.delayed(const Duration(milliseconds: 500));

  @override
  Future<List<CharityCase>> getCases({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
  }) async {
    await _latency();
    final text = query.trim().toLowerCase();
    final result =
        _build().where((item) {
          if (category != null && item.category != category) return false;
          if (urgentOnly && item.status != CaseStatus.urgent) return false;
          if (text.isNotEmpty &&
              !'${item.title} ${item.city}'.toLowerCase().contains(text)) {
            return false;
          }
          return true;
        }).toList()..sort((a, b) {
          final urgent =
              (b.status == CaseStatus.urgent ? 1 : 0) -
              (a.status == CaseStatus.urgent ? 1 : 0);
          return urgent != 0 ? urgent : b.remaining.compareTo(a.remaining);
        });
    return result;
  }

  @override
  Future<CharityCase> getCase(String id) async {
    await _latency();
    for (final item in _build()) {
      if (item.id == id) return item;
    }
    throw const FailureException(UnknownFailure());
  }

  @override
  Future<ImpactSummary> getImpactSummary() async {
    await _latency();
    return const ImpactSummary(
      totalDonated: 12500,
      casesCount: 12,
      volunteerHours: 18,
    );
  }

  List<CharityCase> _build() {
    final ar = PlatformDispatcher.instance.locale.languageCode == 'ar';
    String t(String en, String arabic) => ar ? arabic : en;

    return [
      CharityCase(
        id: '1',
        code: 'C-1024',
        title: t('A better tomorrow for Am Ahmed', 'قلب سليم لعم أحمد'),
        description: t(
          'Am Ahmed needs a heart operation so he can go back to supporting '
              'his family. Your gift helps cover the hospital and treatment '
              'costs through a trusted charity.',
          'عم أحمد محتاج قسطرة قلب عشان يرجع لأسرته بصحة. تبرعك بيساهم في '
              'تكلفة المستشفى والعلاج من خلال جمعية أهل الخير المعتمدة.',
        ),
        category: CaseCategory.health,
        city: t('Cairo', 'القاهرة'),
        status: CaseStatus.urgent,
        targetAmount: 60000,
        raisedAmount: 42000,
        updates: [
          CaseUpdate(
            date: DateTime(2026, 11, 28),
            text: t('Medical report reviewed', 'تمت مراجعة التقرير الطبي'),
          ),
          CaseUpdate(
            date: DateTime(2026, 11, 27),
            text: t(
              'Donations opened for this case',
              'فتح باب التبرعات للحالة',
            ),
          ),
        ],
      ),
      CharityCase(
        id: '2',
        code: 'C-1031',
        title: t('Treatment for little Salma', 'علاج سلمى الصغيرة'),
        description: t(
          'Salma finished her treatment plan thanks to generous donors.',
          'سلمى خلصت خطة علاجها بفضل المتبرعين الكرام.',
        ),
        category: CaseCategory.health,
        city: t('Cairo', 'القاهرة'),
        status: CaseStatus.completed,
        targetAmount: 60000,
        raisedAmount: 60000,
        updates: [
          CaseUpdate(
            date: DateTime(2026, 11, 20),
            text: t('Target reached', 'تم الوصول للمبلغ المطلوب'),
          ),
        ],
      ),
      CharityCase(
        id: '3',
        code: 'C-1042',
        title: t('School fees for three siblings', 'مصاريف مدرسة لثلاثة إخوة'),
        description: t(
          'Three siblings are at risk of leaving school because their family '
              'cannot cover this year\'s fees and supplies.',
          'ثلاثة إخوة معرضين لترك المدرسة لأن أسرتهم مش قادرة على مصاريف '
              'السنة واللوازم.',
        ),
        category: CaseCategory.education,
        city: t('Giza', 'الجيزة'),
        status: CaseStatus.urgent,
        targetAmount: 25000,
        raisedAmount: 9000,
        updates: [
          CaseUpdate(
            date: DateTime(2026, 12, 1),
            text: t('School invoice verified', 'تم التحقق من فاتورة المدرسة'),
          ),
        ],
      ),
      CharityCase(
        id: '4',
        code: 'C-1055',
        title: t(
          'Monthly food boxes for 40 families',
          'كراتين غذاء شهرية لـ40 أسرة',
        ),
        description: t(
          'A monthly box of basic food items for 40 families in need.',
          'كرتونة غذاء شهرية فيها الأساسيات لـ40 أسرة محتاجة.',
        ),
        category: CaseCategory.food,
        city: t('Alexandria', 'الإسكندرية'),
        status: CaseStatus.active,
        targetAmount: 30000,
        raisedAmount: 15000,
      ),
      CharityCase(
        id: '5',
        code: 'C-1063',
        title: t(
          'Fixing a leaking roof before winter',
          'إصلاح سقف بيت قبل الشتا',
        ),
        description: t(
          'A widow and her children live under a roof that leaks in the rain. '
              'The repair must be done before winter.',
          'أرملة وأولادها عايشين تحت سقف بيخر مطر. لازم يتصلح قبل الشتا.',
        ),
        category: CaseCategory.housing,
        city: t('Minya', 'المنيا'),
        status: CaseStatus.urgent,
        targetAmount: 35000,
        raisedAmount: 18000,
      ),
      CharityCase(
        id: '6',
        code: 'C-1070',
        title: t(
          'Laptop for a first-year engineering student',
          'لابتوب لطالب هندسة سنة أولى',
        ),
        description: t(
          'A bright student needs a laptop to follow his engineering courses.',
          'طالب متفوق محتاج لابتوب عشان يتابع مواد الهندسة.',
        ),
        category: CaseCategory.education,
        city: t('Tanta', 'طنطا'),
        status: CaseStatus.active,
        targetAmount: 12000,
        raisedAmount: 7000,
      ),
      CharityCase(
        id: '7',
        code: 'C-0988',
        title: t('Ramadan meals campaign', 'حملة وجبات رمضان'),
        description: t(
          'The campaign has ended. Thank you to everyone who took part.',
          'الحملة انتهت. شكرًا لكل من شارك.',
        ),
        category: CaseCategory.food,
        city: t('Assiut', 'أسيوط'),
        status: CaseStatus.closed,
        targetAmount: 50000,
        raisedAmount: 50000,
      ),
      CharityCase(
        id: '8',
        code: 'C-1081',
        title: t(
          'Dialysis sessions for Hajja Nawal',
          'جلسات غسيل كلى للحاجة نوال',
        ),
        description: t(
          'Hajja Nawal needs three dialysis sessions a week for the next six '
              'months.',
          'الحاجة نوال محتاجة تلات جلسات غسيل كلى في الأسبوع لمدة ستة شهور.',
        ),
        category: CaseCategory.health,
        city: t('Mansoura', 'المنصورة'),
        status: CaseStatus.urgent,
        targetAmount: 48000,
        raisedAmount: 22000,
      ),
    ];
  }
}
