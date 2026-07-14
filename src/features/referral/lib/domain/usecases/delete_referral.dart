import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/domain/repositories/i_repositories/i_referral_repository.dart';

class DeleteReferral implements IEitherUseCase<bool, ReferralDeleteData> {
  final IReferralRepository _iReferralRepository;

  DeleteReferral(this._iReferralRepository);

  @override
  Future<Either<IFailure, bool>> call(ReferralDeleteData params) async =>
      _iReferralRepository.deleteReferral(params);
}
