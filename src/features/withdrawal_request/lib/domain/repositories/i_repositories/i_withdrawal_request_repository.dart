import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_list_query.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_query.dart';

import '../../entities/withdrawal_request_entity.dart';

abstract class IWithdrawalRequestRepository {
  Future<Either<IFailure, String>> saveWithdrawalRequest(
      WithdrawalRequestFormData withdrawalRequestFormData);
  Future<Either<IFailure, bool>> updateWithdrawalRequest(
      WithdrawalRequestFormData withdrawalRequestFormData);
  Future<Either<IFailure, bool>> deleteWithdrawalRequest(
      WithdrawalRequestDeleteData withdrawalRequestDeleteData);
  Future<Either<IFailure, WithdrawalRequestEntity>> getWithdrawalRequest(
      WithdrawalRequestQuery withdrawalRequestQuery);

  Option<Stream<List<WithdrawalRequestEntity>>> getStreamAllWithdrawalRequests(
      WithdrawalRequestListQuery withdrawalRequestListQuery);
}
