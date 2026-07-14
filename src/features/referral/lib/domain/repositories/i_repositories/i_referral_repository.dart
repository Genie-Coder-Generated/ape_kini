import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/data/models/referral_list_query.dart';
import 'package:referral/applications/data/models/referral_query.dart';

import '../../entities/referral_entity.dart';

abstract class IReferralRepository {
  Future<Either<IFailure, String>> saveReferral(
      ReferralFormData referralFormData);
  Future<Either<IFailure, bool>> updateReferral(
      ReferralFormData referralFormData);
  Future<Either<IFailure, bool>> deleteReferral(
      ReferralDeleteData referralDeleteData);
  Future<Either<IFailure, ReferralEntity>> getReferral(
      ReferralQuery referralQuery);

  Option<Stream<List<ReferralEntity>>> getStreamAllReferrals(
      ReferralListQuery referralListQuery);
}
