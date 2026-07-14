import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/domain/repositories/i_repositories/i_referral_repository.dart';

class UpdateReferral implements IEitherUseCase<bool, ReferralFormData> {
  final IReferralRepository _iReferralRepository;

  UpdateReferral(this._iReferralRepository);

  @override
  Future<Either<IFailure, bool>> call(ReferralFormData params) async =>
      _iReferralRepository.updateReferral(params);
}
