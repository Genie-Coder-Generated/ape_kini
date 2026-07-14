import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/domain/repositories/i_repositories/i_referral_repository.dart';
import 'package:referral/applications/data/models/referral_query.dart';

class GetReferral implements IEitherUseCase<ReferralEntity, ReferralQuery> {
  final IReferralRepository _iReferralRepository;

  GetReferral(this._iReferralRepository);

  @override
  Future<Either<IFailure, ReferralEntity>> call(ReferralQuery params) async =>
      _iReferralRepository.getReferral(params);
}
