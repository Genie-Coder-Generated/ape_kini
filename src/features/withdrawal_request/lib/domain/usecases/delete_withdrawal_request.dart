import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/domain/repositories/i_repositories/i_withdrawal_request_repository.dart';

class DeleteWithdrawalRequest
    implements IEitherUseCase<bool, WithdrawalRequestDeleteData> {
  final IWithdrawalRequestRepository _iWithdrawalRequestRepository;

  DeleteWithdrawalRequest(this._iWithdrawalRequestRepository);

  @override
  Future<Either<IFailure, bool>> call(
          WithdrawalRequestDeleteData params) async =>
      _iWithdrawalRequestRepository.deleteWithdrawalRequest(params);
}
