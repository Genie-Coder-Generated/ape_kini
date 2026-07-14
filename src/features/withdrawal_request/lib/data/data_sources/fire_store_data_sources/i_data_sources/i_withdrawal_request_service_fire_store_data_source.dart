import 'package:withdrawal_request/data/models/withdrawal_request_model.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';

abstract class IWithdrawalRequestServiceFireStoreDataSource {
  Future<String?> saveWithdrawalRequest({
    required WithdrawalRequestModel withdrawalRequest,
  });

  Future<bool> updateWithdrawalRequest({
    required WithdrawalRequestModel withdrawalRequest,
  });

  Future<bool> deleteWithdrawalRequest({
    required String withdrawalRequestId,
  });

  Future<WithdrawalRequestEntity?> getWithdrawalRequest({
    required String withdrawalRequestId,
  });

  Stream<List<WithdrawalRequestEntity>>? getStreamAllWithdrawalRequests();
}
