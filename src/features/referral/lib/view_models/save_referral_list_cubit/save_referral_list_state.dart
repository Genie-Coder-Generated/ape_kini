part of 'save_referral_list_cubit.dart';

abstract class SaveReferralListState extends Equatable {
  const SaveReferralListState();
}

class SaveReferralListInitial extends SaveReferralListState {
  @override
  List<Object> get props => [];
}

class ReferralSaving extends SaveReferralListState {
  @override
  List<Object?> get props => [];
}

class ReferralSaved extends SaveReferralListState {
  final String? referralId;

  const ReferralSaved({this.referralId});
  @override
  List<Object?> get props => [referralId];
}

class ReferralListSaving extends SaveReferralListState {
  @override
  List<Object?> get props => [];
}

class ReferralListSaved extends SaveReferralListState {
  @override
  List<Object?> get props => [];
}

class ReferralSavingFailed extends SaveReferralListState {
  final String message;

  const ReferralSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class ReferralSubmissionFailed extends SaveReferralListState {
  final String message;

  const ReferralSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
