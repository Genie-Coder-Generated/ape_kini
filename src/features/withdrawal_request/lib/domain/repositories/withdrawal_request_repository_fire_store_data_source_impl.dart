import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_delete_data.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_list_query.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_query.dart';
import 'package:withdrawal_request/data/data_sources/fire_store_data_sources/i_data_sources/i_withdrawal_request_service_fire_store_data_source.dart';

import '../../data/models/withdrawal_request_model.dart';
import '../entities/withdrawal_request_entity.dart';
import 'i_repositories/i_withdrawal_request_repository.dart';

class WithdrawalRequestRepositoryFireStoreDataSourceImpl
    implements IWithdrawalRequestRepository {
  WithdrawalRequestRepositoryFireStoreDataSourceImpl(
      {required this.iWithdrawalRequestServiceFireStoreDataSource});

  final IWithdrawalRequestServiceFireStoreDataSource
      iWithdrawalRequestServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveWithdrawalRequest(
      WithdrawalRequestFormData withdrawalRequestFormData) async {
    try {
      WithdrawalRequestEntity withdrawalRequestEntity =
          withdrawalRequestFormData.withdrawalRequestEntity;
      final WithdrawalRequestModel withdrawalRequestModel =
          WithdrawalRequestModel.fromJson(withdrawalRequestEntity.toJson());

      final String? withdrawalRequestId =
          await iWithdrawalRequestServiceFireStoreDataSource
              .saveWithdrawalRequest(
        withdrawalRequest: withdrawalRequestModel,
      );

      if (withdrawalRequestId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(withdrawalRequestId);
    } catch (e) {
      debugPrint(
          'WithdrawalRequestRepositoryFireStoreDataSourceImpl | saveWithdrawalRequest | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateWithdrawalRequest(
      WithdrawalRequestFormData withdrawalRequestFormData) async {
    try {
      WithdrawalRequestEntity withdrawalRequestEntity =
          withdrawalRequestFormData.withdrawalRequestEntity;
      final WithdrawalRequestModel withdrawalRequestModel =
          WithdrawalRequestModel.fromJson(withdrawalRequestEntity.toJson());

      bool isUpdated = await iWithdrawalRequestServiceFireStoreDataSource
          .updateWithdrawalRequest(
        withdrawalRequest: withdrawalRequestModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'WithdrawalRequestRepositoryFireStoreDataSourceImpl | updateWithdrawalRequest | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteWithdrawalRequest(
      WithdrawalRequestDeleteData withdrawalRequestDeleteData) async {
    try {
      String withdrawalRequestId =
          withdrawalRequestDeleteData.withdrawalRequestId;

      bool hasDeleted = await iWithdrawalRequestServiceFireStoreDataSource
          .deleteWithdrawalRequest(
        withdrawalRequestId: withdrawalRequestId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'WithdrawalRequestRepositoryFireStoreDataSourceImpl | deleteWithdrawalRequest | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, WithdrawalRequestEntity>> getWithdrawalRequest(
      WithdrawalRequestQuery withdrawalRequestQuery) async {
    try {
      final String? withdrawalRequestId =
          withdrawalRequestQuery.withdrawalRequestId;

      if (withdrawalRequestId == null) {
        return const Left<FireStoreDbFailure, WithdrawalRequestEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final WithdrawalRequestEntity? withdrawalRequest =
          await iWithdrawalRequestServiceFireStoreDataSource
              .getWithdrawalRequest(
        withdrawalRequestId: withdrawalRequestId,
      );

      if (withdrawalRequest == null) {
        return const Left<DbFailure, WithdrawalRequestEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, WithdrawalRequestEntity>(withdrawalRequest);
    } catch (e) {
      debugPrint(
          'WithdrawalRequestRepositoryFireStoreDataSourceImpl | getWithdrawalRequest | error: $e');
      return const Left<DbFailure, WithdrawalRequestEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<WithdrawalRequestEntity>>> getStreamAllWithdrawalRequests(
      WithdrawalRequestListQuery withdrawalRequestListQuery) {
    try {
      return optionOf<Stream<List<WithdrawalRequestEntity>>>(
          iWithdrawalRequestServiceFireStoreDataSource
              .getStreamAllWithdrawalRequests());
    } catch (e) {
      debugPrint(
          'WithdrawalRequestRepositoryFireStoreDataSourceImpl | getStreamAllWithdrawalRequests | error: $e');
      return none();
    }
  }
}
