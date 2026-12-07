part of 'profile_cubit.dart';

class ProfileState extends Equatable {
  const ProfileState({this.summary});

  final ImpactSummary? summary;

  @override
  List<Object?> get props => [summary];
}