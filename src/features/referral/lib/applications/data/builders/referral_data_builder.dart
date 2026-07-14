import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/domain/entities/referral_entity.dart';

import 'i_builder/i_referral_data_builder.dart';

class ReferralDataBuilder implements IReferralDataBuilder {
  const ReferralDataBuilder();

  @override
  ReferralFormData? buildFormData({
    required ReferralEntity? referralEntity,
  }) {
    if (referralEntity == null) {
      return null;
    }

    return ReferralFormData(
      referralEntity: referralEntity,
    );
  }

  @override
  ReferralDeleteData? buildDeleteData({
    required String? referralId,
  }) {
    if (referralId == null) {
      return null;
    }

    return ReferralDeleteData(
      referralId: referralId,
    );
  }
}
