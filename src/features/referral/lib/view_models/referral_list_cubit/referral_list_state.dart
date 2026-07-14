part of 'referral_list_cubit.dart';

abstract class ReferralListState extends Equatable {
  const ReferralListState();
}

class ReferralListInitial extends ReferralListState {
  @override
  List<Object> get props => [];
}

class ReferralListLoading extends ReferralListState {
  @override
  List<Object?> get props => [];
}

class ReferralListEmpty extends ReferralListState {
  @override
  List<Object> get props => [];
}

class ReferralListLoaded extends ReferralListState {
  final List<ReferralEntity> referralList;

  const ReferralListLoaded({required this.referralList});

  @override
  List<Object> get props => [referralList];
}

class ReferralListLoadingFailed extends ReferralListState {
  final String message;

  const ReferralListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
