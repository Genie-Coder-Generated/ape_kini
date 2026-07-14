import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/domain/repositories/i_repositories/i_withdrawal_request_repository.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_query.dart';

class GetWithdrawalRequest
    implements IEitherUseCase<WithdrawalRequestEntity, WithdrawalRequestQuery> {
  final IWithdrawalRequestRepository _iWithdrawalRequestRepository;

  GetWithdrawalRequest(this._iWithdrawalRequestRepository);

  @override
  Future<Either<IFailure, WithdrawalRequestEntity>> call(
          WithdrawalRequestQuery params) async =>
      _iWithdrawalRequestRepository.getWithdrawalRequest(params);
}
