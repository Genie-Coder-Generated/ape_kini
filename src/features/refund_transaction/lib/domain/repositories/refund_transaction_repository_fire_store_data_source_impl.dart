import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_form_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_delete_data.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_list_query.dart';
import 'package:refund_transaction/applications/data/models/refund_transaction_query.dart';
import 'package:refund_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_refund_transaction_service_fire_store_data_source.dart';

import '../../data/models/refund_transaction_model.dart';
import '../entities/refund_transaction_entity.dart';
import 'i_repositories/i_refund_transaction_repository.dart';

class RefundTransactionRepositoryFireStoreDataSourceImpl
    implements IRefundTransactionRepository {
  RefundTransactionRepositoryFireStoreDataSourceImpl(
      {required this.iRefundTransactionServiceFireStoreDataSource});

  final IRefundTransactionServiceFireStoreDataSource
      iRefundTransactionServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveRefundTransaction(
      RefundTransactionFormData refundTransactionFormData) async {
    try {
      RefundTransactionEntity refundTransactionEntity =
          refundTransactionFormData.refundTransactionEntity;
      final RefundTransactionModel refundTransactionModel =
          RefundTransactionModel.fromJson(refundTransactionEntity.toJson());

      final String shopId = refundTransactionFormData.shopId;

      final String branchId = refundTransactionFormData.branchId;

      final String? refundTransactionId =
          await iRefundTransactionServiceFireStoreDataSource
              .saveRefundTransaction(
        refundTransaction: refundTransactionModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (refundTransactionId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(refundTransactionId);
    } catch (e) {
      debugPrint(
          'RefundTransactionRepositoryFireStoreDataSourceImpl | saveRefundTransaction | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateRefundTransaction(
      RefundTransactionFormData refundTransactionFormData) async {
    try {
      RefundTransactionEntity refundTransactionEntity =
          refundTransactionFormData.refundTransactionEntity;
      final RefundTransactionModel refundTransactionModel =
          RefundTransactionModel.fromJson(refundTransactionEntity.toJson());

      final String shopId = refundTransactionFormData.shopId;

      final String branchId = refundTransactionFormData.branchId;

      bool isUpdated = await iRefundTransactionServiceFireStoreDataSource
          .updateRefundTransaction(
        refundTransaction: refundTransactionModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'RefundTransactionRepositoryFireStoreDataSourceImpl | updateRefundTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRefundTransaction(
      RefundTransactionDeleteData refundTransactionDeleteData) async {
    try {
      String refundTransactionId =
          refundTransactionDeleteData.refundTransactionId;

      String shopId = refundTransactionDeleteData.shopId;

      String branchId = refundTransactionDeleteData.branchId;

      bool hasDeleted = await iRefundTransactionServiceFireStoreDataSource
          .deleteRefundTransaction(
        refundTransactionId: refundTransactionId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'RefundTransactionRepositoryFireStoreDataSourceImpl | deleteRefundTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, RefundTransactionEntity>> getRefundTransaction(
      RefundTransactionQuery refundTransactionQuery) async {
    try {
      final String? refundTransactionId =
          refundTransactionQuery.refundTransactionId;

      final String? shopId = refundTransactionQuery.shopId;

      final String? branchId = refundTransactionQuery.branchId;

      if (refundTransactionId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, RefundTransactionEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final RefundTransactionEntity? refundTransaction =
          await iRefundTransactionServiceFireStoreDataSource
              .getRefundTransaction(
        refundTransactionId: refundTransactionId,
        shopId: shopId,
        branchId: branchId,
      );

      if (refundTransaction == null) {
        return const Left<DbFailure, RefundTransactionEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, RefundTransactionEntity>(refundTransaction);
    } catch (e) {
      debugPrint(
          'RefundTransactionRepositoryFireStoreDataSourceImpl | getRefundTransaction | error: $e');
      return const Left<DbFailure, RefundTransactionEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<RefundTransactionEntity>>>
      getAllRefundTransactions(
          RefundTransactionListQuery refundTransactionListQuery) async {
    try {
      final String? shopId = refundTransactionListQuery.shopId;

      final String? branchId = refundTransactionListQuery.branchId;

      if (shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, List<RefundTransactionEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<RefundTransactionEntity>? allRefundTransactions =
          await iRefundTransactionServiceFireStoreDataSource
              .getAllRefundTransactions(
        shopId: shopId,
        branchId: branchId,
      );

      if (allRefundTransactions != null) {
        return Right<IFailure, List<RefundTransactionEntity>>(
            allRefundTransactions);
      }

      return const Left<DbFailure, List<RefundTransactionEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'RefundTransactionRepositoryFireStoreDataSourceImpl | getAllRefundTransactions | error: $e');
      return const Left<DbFailure, List<RefundTransactionEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
