import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/domain/entities/referral_entity.dart';

abstract class IReferralDataBuilder {
  /// Builds form data for saving or updating
  ReferralFormData? buildFormData({
    required ReferralEntity? referralEntity,
  });

  /// Builds delete request data
  ReferralDeleteData? buildDeleteData({
    required String? referralId,
  });
}
