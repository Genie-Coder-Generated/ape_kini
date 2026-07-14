import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';

extension ReferralSelectionExtension on ReferralSelectionCubit {
  ReferralEntity? get selectedReferral {
    final state = this.state;
    return state is ReferralSelected ? state.referralEntity : null;
  }
}
