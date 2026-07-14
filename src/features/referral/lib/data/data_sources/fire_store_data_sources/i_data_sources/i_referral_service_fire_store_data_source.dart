import 'package:referral/data/models/referral_model.dart';
import 'package:referral/domain/entities/referral_entity.dart';

abstract class IReferralServiceFireStoreDataSource {
  Future<String?> saveReferral({
    required ReferralModel referral,
    required String userId,
  });

  Future<bool> updateReferral({
    required ReferralModel referral,
    required String userId,
  });

  Future<bool> deleteReferral({
    required String referralId,
    required String userId,
  });

  Future<ReferralEntity?> getReferral({
    required String referralId,
    required String userId,
  });

  Stream<List<ReferralEntity>>? getStreamAllReferrals({
    required String userId,
  });
}
