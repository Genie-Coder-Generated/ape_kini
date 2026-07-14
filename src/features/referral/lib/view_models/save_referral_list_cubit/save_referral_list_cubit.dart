import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:referral/referral.dart';
import 'package:referral/applications/managers/referral_data_manager.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';

// Referral save list item state
part 'save_referral_list_state.dart';

// Start Referral Save List Item Cubit from here
class SaveReferralListCubit extends Cubit<SaveReferralListState> {
  SaveReferralListCubit({
    required this.referralDataManager,
  }) : super(SaveReferralListInitial());

  final ReferralDataManager referralDataManager;

  Future<void> saveReferrals({required List<ReferralEntity> referrals}) async {
    emit(ReferralListSaving());

    for (var referralEntity in referrals) {
      emit(ReferralSaving());

      final ReferralFormData referralFormData = ReferralFormData(
        referralEntity: referralEntity,
      );

      referralDataManager.saveReferralInfo(referralFormData: referralFormData);
    }

    emit(ReferralListSaved());
  }
}
