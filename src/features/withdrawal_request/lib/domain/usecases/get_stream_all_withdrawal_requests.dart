import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/domain/repositories/i_repositories/i_withdrawal_request_repository.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_list_query.dart';

class GetStreamAllWithdrawalRequests
    implements
        IOptionStreamUseCase<List<WithdrawalRequestEntity>,
            WithdrawalRequestListQuery> {
  final IWithdrawalRequestRepository _iWithdrawalRequestRepository;

  GetStreamAllWithdrawalRequests(this._iWithdrawalRequestRepository);

  @override
  Option<Stream<List<WithdrawalRequestEntity>>> call(
          WithdrawalRequestListQuery params) =>
      _iWithdrawalRequestRepository.getStreamAllWithdrawalRequests(params);
}
