part of 'referral_selection_cubit.dart';

abstract class ReferralSelectionState extends Equatable {
  const ReferralSelectionState();
}

class ReferralSelectInitial extends ReferralSelectionState {
  @override
  List<Object> get props => [];
}

class ReferralSelected extends ReferralSelectionState {
  final ReferralEntity referralEntity;

  const ReferralSelected(this.referralEntity);

  @override
  List<Object> get props => [referralEntity];
}

class ReferralUnSelect extends ReferralSelectionState {
  @override
  List<Object> get props => [];
}
