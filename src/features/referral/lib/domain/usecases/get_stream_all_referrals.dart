import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/domain/repositories/i_repositories/i_referral_repository.dart';
import 'package:referral/applications/data/models/referral_list_query.dart';

class GetStreamAllReferrals
    implements IOptionStreamUseCase<List<ReferralEntity>, ReferralListQuery> {
  final IReferralRepository _iReferralRepository;

  GetStreamAllReferrals(this._iReferralRepository);

  @override
  Option<Stream<List<ReferralEntity>>> call(ReferralListQuery params) =>
      _iReferralRepository.getStreamAllReferrals(params);
}
