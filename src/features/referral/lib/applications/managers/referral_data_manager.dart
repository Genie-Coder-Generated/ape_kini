import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/constants/referral_txt_const.dart';
import 'package:referral/domain/usecases/delete_referral.dart';
import 'package:referral/domain/usecases/save_referral.dart';
import 'package:referral/domain/usecases/update_referral.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ReferralDataManager {
  final SaveReferral saveReferral;
  final UpdateReferral updateReferral;
  final DeleteReferral deleteReferral;

  ReferralDataManager({
    required this.saveReferral,
    required this.updateReferral,
    required this.deleteReferral,
  });

  Future<String?> saveReferralInfo({
    required ReferralFormData referralFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveReferral(
      referralFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ReferralTxtConst.referralSavedSuccessfully,
    );
  }

  Future<void> updateReferralInfo({
    required ReferralFormData referralFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateReferral(
      referralFormData,
    );

    eitherResponse.handleReport(
      successMsg: ReferralTxtConst.referralUpdatedSuccessfully,
    );
  }

  Future<void> deleteReferralInfo({
    required ReferralDeleteData referralDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteReferral(
      referralDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ReferralTxtConst.referralDeletedSuccessfully,
    );
  }
}
