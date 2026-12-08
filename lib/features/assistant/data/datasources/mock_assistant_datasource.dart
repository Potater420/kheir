import '../../domain/entities/assistant_intent.dart';
import 'assistant_remote_datasource.dart';

/// A fake assistant that guesses from keywords, in English and Arabic.
class MockAssistantDataSource implements AssistantRemoteDataSource {
  const MockAssistantDataSource();

  @override
  Future<AssistantIntent> interpret(String text) async {
    final normalized = _normalize(text);
    final amount = _amount(text);

    bool has(List<String> words) =>
        words.any((word) => normalized.contains(_normalize(word)));
    bool hasWord(List<String> words) => words.any(
          (word) => RegExp('\\b$word\\b').hasMatch(normalized),
        );

    if (has([
      'where is my donation',
      'my donation',
      'track',
      'status',
      'receipt',
      'تبرعي',
      'وصل فين',
      'اتخصم',
      'ايصال',
    ])) {
      return const AssistantIntent(AssistantIntentType.donationStatus);
    }
    if (has([
      'diagnos',
      'prescri',
      'symptom',
      'medicine',
      'تشخيص',
      'تحاليل',
      'دواء',
      'روشتة',
    ])) {
      return const AssistantIntent(AssistantIntentType.medical);
    }
    if (has(['suggest', 'recommend', 'رشح'])) {
      return AssistantIntent(AssistantIntentType.recommendCase, amount: amount);
    }
    if (has(['donate', 'تبرع']) && amount != null) {
      return AssistantIntent(
        AssistantIntentType.confirmDonation,
        amount: amount,
      );
    }
    if (has(['volunteer', 'تطوع'])) {
      return const AssistantIntent(AssistantIntentType.volunteer);
    }
    if (has(['urgent', 'عاجل'])) {
      return const AssistantIntent(AssistantIntentType.urgentCases);
    }
    if (has(['health', 'صحه', 'صحي'])) {
      return const AssistantIntent(AssistantIntentType.healthCases);
    }
    if (has(['case', 'حاله', 'حالات'])) {
      return AssistantIntent(AssistantIntentType.recommendCase, amount: amount);
    }
    if (hasWord(['hi', 'hello', 'hey']) ||
        has(['مرحبا', 'اهلا', 'السلام', 'ازيك'])) {
      return const AssistantIntent(AssistantIntentType.greeting);
    }
    return const AssistantIntent(AssistantIntentType.unknown);
  }

  /// Lowercase, Western digits, and Arabic letters written one way, so
  /// "أهلا" and "اهلا" match.
  String _normalize(String text) {
    var result = text.toLowerCase();
    const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
    for (var index = 0; index < arabicDigits.length; index++) {
      result = result.replaceAll(arabicDigits[index], '$index');
    }
    return result
        .replaceAll(RegExp('[أإآ]'), 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp('[\u064B-\u0652]'), '');
  }

  int? _amount(String text) {
    final match = RegExp(r'\d[\d,]*').firstMatch(_normalize(text));
    if (match == null) return null;
    final value = int.tryParse(match.group(0)!.replaceAll(',', ''));
    return value == null || value <= 0 ? null : value;
  }
}