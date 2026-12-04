part of 'case_detail_cubit.dart';

enum CaseDetailStatus { loading, loaded, failure }

class CaseDetailState extends Equatable {
  const CaseDetailState({
    this.status = CaseDetailStatus.loading,
    this.item,
    this.failure,
  });

  final CaseDetailStatus status;
  final CharityCase? item;
  final Failure? failure;

  @override
  List<Object?> get props => [status, item, failure];
}