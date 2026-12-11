import 'dart:ui';

import '../../../../core/error/failure.dart';
import '../../../../core/error/failure_exception.dart';
import '../../domain/entities/case_filter.dart';
import '../../domain/entities/charity_case.dart';
import '../../domain/entities/impact_summary.dart';
import 'cases_remote_datasource.dart';

/// Fake data so the screens can be built before the backend has cases.
/// Like the real API will, it answers in the device language. The stories are
/// made-up examples.
class MockCasesDataSource implements CasesRemoteDataSource {
  const MockCasesDataSource();

  Future<void> _latency() => Future<void>.delayed(
        const Duration(milliseconds: 500),
      );

  @override
  Future<List<CharityCase>> getCases({
    CaseCategory? category,
    String query = '',
    bool urgentOnly = false,
    CaseFunding? funding,
    int? maxRemaining,
  }) async {
    await _latency();
    final text = query.trim().toLowerCase();
    final result = _build().where((item) {
      if (category != null && item.category != category) return false;
      if (urgentOnly && item.status != CaseStatus.urgent) return false;
      if (funding != null) {
        final matches = switch (funding) {
          CaseFunding.active => item.acceptsDonations,
          CaseFunding.completed => item.status == CaseStatus.completed,
          CaseFunding.closed => item.status == CaseStatus.closed,
        };
        if (!matches) return false;
      }
      if (maxRemaining != null && item.remaining > maxRemaining) return false;
      if (text.isNotEmpty &&
          !'${item.title} ${item.city}'.toLowerCase().contains(text)) {
        return false;
      }
      return true;
    }).toList()
      ..sort((a, b) {
        final urgent = (b.status == CaseStatus.urgent ? 1 : 0) -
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
        story: t(
          'I worked as a carpenter for 35 years. Last winter my chest started '
              'to hurt whenever I climbed stairs, and the doctor said my heart '
              'needs an operation. I never thought I would ask anyone for '
              'help. If God grants me health, I will be back in my workshop '
              'before spring.',
          'اشتغلت نجار 35 سنة. الشتا اللي فات صدري بقى بيوجعني لما أطلع '
              'السلم، والدكتور قال قلبي محتاج عملية. عمري ما مديت إيدي لحد، '
              'بس دلوقتي محتاج مساعدتكم. لو ربنا كرمني بالشفا، هرجع الورشة '
              'قبل الربيع.',
        ),
        storyAuthor: t('Ahmed, 58, carpenter', 'أحمد، 58 سنة، نجار'),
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
            text: t('Donations opened for this case', 'فتح باب التبرعات للحالة'),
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
        story: t(
          'Salma finished her treatment, thank God, and she goes back to '
              'school next week. Thank you to everyone who stood with us.',
          'سلمى خلصت علاجها الحمد لله، وهترجع المدرسة الأسبوع الجاي. شكرًا '
              'لكل حد وقف جنبنا.',
        ),
        storyAuthor: t("Salma's mother", 'والدة سلمى'),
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
        title: t(
          'School fees for three siblings',
          'مصاريف مدرسة لثلاثة إخوة',
        ),
        description: t(
          'Three siblings are at risk of leaving school because their family '
              'cannot cover this year\'s fees and supplies.',
          'ثلاثة إخوة معرضين لترك المدرسة لأن أسرتهم مش قادرة على مصاريف '
              'السنة واللوازم.',
        ),
        story: t(
          'I am the eldest of three. My father passed away, and my mother '
              'cleans offices during the day. I want my brothers to finish '
              'school and never have to leave it.',
          'أنا أكبر إخواتي التلاتة. بابا اتوفى وماما بتنضف مكاتب بالنهار. '
              'نفسي إخواتي يكملوا مدرستهم ومايسيبوهاش.',
        ),
        storyAuthor: t('Mariam, 16', 'مريم، 16 سنة'),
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
        story: t(
          'Every month we meet these families and see their faces when they '
              'open a box of everyday basics. That box lets a mother sleep '
              'without worry.',
          'كل شهر بنقابل الأسر دي وبنشوف فرحتهم بكرتونة فيها أساسيات البيت. '
              'الكرتونة دي بتريّح بال أم قبل ما تنام.',
        ),
        storyAuthor: t('Hoda, campaign coordinator', 'هدى، منسقة الحملة'),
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
        story: t(
          'When it rains, water comes into the room where my children sleep. '
              'I put out buckets and wake up at night to empty them. I only '
              'want a roof that protects us this winter.',
          'لما بتمطر، المية بتنزل في الأوضة اللي بينام فيها ولادي. بحط '
              'جرادل وبصحى بالليل أفضيها. نفسي بس في سقف يحمينا الشتا ده.',
        ),
        storyAuthor: t('Nadia, mother of three', 'نادية، أم لثلاثة أطفال'),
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
        story: t(
          'I got into engineering and I was so happy, but I do not have a '
              'laptop. I do my assignments at an internet cafe until it '
              'closes. A laptop would change everything for me.',
          'دخلت هندسة وكنت فرحان جدًا، بس معنديش لابتوب. بعمل التكليفات في '
              'سنتر إنترنت لحد ما يقفل. لابتوب هيفرق معايا جدًا.',
        ),
        storyAuthor: t('Youssef, 18', 'يوسف، 18 سنة'),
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
        story: t(
          'The campaign is over, and thanks to you thousands of meals '
              'reached families in Assiut. Thank you from the bottom of our '
              'hearts.',
          'الحملة خلصت، وبفضلكم وصلت آلاف الوجبات لأسر في أسيوط. شكرًا من '
              'القلب.',
        ),
        storyAuthor: t('The campaign team', 'فريق الحملة'),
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
        story: t(
          'I go to the hospital three times a week. I am tired, but what I '
              'fear most is having to stop the sessions. Your support lets me '
              'carry on.',
          'بروح المستشفى تلات مرات في الأسبوع. تعبانة، بس أكتر حاجة بخاف '
              'منها إني أوقف الجلسات. دعمكم بيخليني أكمل.',
        ),
        storyAuthor: t('Nawal, 64', 'نوال، 64 سنة'),
        category: CaseCategory.health,
        city: t('Mansoura', 'المنصورة'),
        status: CaseStatus.urgent,
        targetAmount: 48000,
        raisedAmount: 22000,
      ),
    ];
  }
}