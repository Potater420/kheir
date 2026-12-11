import '../domain/entities/charity_case.dart';
import '../domain/entities/impact_summary.dart';

/// Made-up data that the loading skeletons draw their shapes from. The
/// skeleton package turns the real layout into gray bars, so the text only
/// needs to be about as long as the real text.
final List<CharityCase> skeletonCases = List.generate(
  4,
  (index) => CharityCase(
    id: 'skeleton-$index',
    code: 'C-0000',
    title: 'A long case title that fills the line',
    description:
        'A short description of the case that explains who needs '
        'help and why. It runs over a few lines, so the loading skeleton '
        'looks like the real page. It also has a second sentence here.',
    category: CaseCategory.health,
    city: 'Cairo',
    status: CaseStatus.urgent,
    targetAmount: 60000,
    raisedAmount: 30000,
    story:
        'A short story written by the person the case is about, in the '
        'first person. It runs over a few lines, so the loading skeleton '
        'looks like the real page.',
    storyAuthor: 'Name, 40',
    updates: [
      CaseUpdate(date: DateTime(2026), text: 'A short update about the case'),
      CaseUpdate(date: DateTime(2026), text: 'Another short update here'),
    ],
  ),
);

const skeletonImpact = ImpactSummary(
  totalDonated: 12500,
  casesCount: 12,
  volunteerHours: 18,
);
