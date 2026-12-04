import 'package:equatable/equatable.dart';

/// The "your kindness so far" numbers on the home screen.
class ImpactSummary extends Equatable {
  const ImpactSummary({
    required this.totalDonated,
    required this.casesCount,
    required this.volunteerHours,
  });

  final int totalDonated;
  final int casesCount;
  final int volunteerHours;

  @override
  List<Object?> get props => [totalDonated, casesCount, volunteerHours];
}