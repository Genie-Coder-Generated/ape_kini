import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/domain/repositories/i_repositories/i_withdrawal_request_repository.dart';

class UpdateWithdrawalRequest
    implements IEitherUseCase<bool, WithdrawalRequestFormData> {
  final IWithdrawalRequestRepository _iWithdrawalRequestRepository;

  UpdateWithdrawalRequest(this._iWithdrawalRequestRepository);

  @override
  Future<Either<IFailure, bool>> call(WithdrawalRequestFormData params) async =>
      _iWithdrawalRequestRepository.updateWithdrawalRequest(params);
}
