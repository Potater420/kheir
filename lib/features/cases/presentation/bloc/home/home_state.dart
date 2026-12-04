part of 'home_cubit.dart';

enum HomeStatus { loading, loaded, failure }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.loading,
    this.summary,
    this.urgentCases = const [],
    this.failure,
  });

  final HomeStatus status;
  final ImpactSummary? summary;
  final List<CharityCase> urgentCases;
  final Failure? failure;

  @override
  List<Object?> get props => [status, summary, urgentCases, failure];
}