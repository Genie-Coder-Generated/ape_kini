import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_list_query.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_query.dart';
import 'package:sell_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_sell_transaction_service_fire_store_data_source.dart';

import '../../data/models/sell_transaction_model.dart';
import '../entities/sell_transaction_entity.dart';
import 'i_repositories/i_sell_transaction_repository.dart';

class SellTransactionRepositoryFireStoreDataSourceImpl
    implements ISellTransactionRepository {
  SellTransactionRepositoryFireStoreDataSourceImpl(
      {required this.iSellTransactionServiceFireStoreDataSource});

  final ISellTransactionServiceFireStoreDataSource
      iSellTransactionServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSellTransaction(
      SellTransactionFormData sellTransactionFormData) async {
    try {
      SellTransactionEntity sellTransactionEntity =
          sellTransactionFormData.sellTransactionEntity;
      final SellTransactionModel sellTransactionModel =
          SellTransactionModel.fromJson(sellTransactionEntity.toJson());

      final String shopId = sellTransactionFormData.shopId;

      final String branchId = sellTransactionFormData.branchId;

      final String? sellTransactionId =
          await iSellTransactionServiceFireStoreDataSource.saveSellTransaction(
        sellTransaction: sellTransactionModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (sellTransactionId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(sellTransactionId);
    } catch (e) {
      debugPrint(
          'SellTransactionRepositoryFireStoreDataSourceImpl | saveSellTransaction | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSellTransaction(
      SellTransactionFormData sellTransactionFormData) async {
    try {
      SellTransactionEntity sellTransactionEntity =
          sellTransactionFormData.sellTransactionEntity;
      final SellTransactionModel sellTransactionModel =
          SellTransactionModel.fromJson(sellTransactionEntity.toJson());

      final String shopId = sellTransactionFormData.shopId;

      final String branchId = sellTransactionFormData.branchId;

      bool isUpdated = await iSellTransactionServiceFireStoreDataSource
          .updateSellTransaction(
        sellTransaction: sellTransactionModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SellTransactionRepositoryFireStoreDataSourceImpl | updateSellTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSellTransaction(
      SellTransactionDeleteData sellTransactionDeleteData) async {
    try {
      String sellTransactionId = sellTransactionDeleteData.sellTransactionId;

      String shopId = sellTransactionDeleteData.shopId;

      String branchId = sellTransactionDeleteData.branchId;

      bool hasDeleted = await iSellTransactionServiceFireStoreDataSource
          .deleteSellTransaction(
        sellTransactionId: sellTransactionId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SellTransactionRepositoryFireStoreDataSourceImpl | deleteSellTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SellTransactionEntity>> getSellTransaction(
      SellTransactionQuery sellTransactionQuery) async {
    try {
      final String? sellTransactionId = sellTransactionQuery.sellTransactionId;

      final String? shopId = sellTransactionQuery.shopId;

      final String? branchId = sellTransactionQuery.branchId;

      if (sellTransactionId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, SellTransactionEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SellTransactionEntity? sellTransaction =
          await iSellTransactionServiceFireStoreDataSource.getSellTransaction(
        sellTransactionId: sellTransactionId,
        shopId: shopId,
        branchId: branchId,
      );

      if (sellTransaction == null) {
        return const Left<DbFailure, SellTransactionEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SellTransactionEntity>(sellTransaction);
    } catch (e) {
      debugPrint(
          'SellTransactionRepositoryFireStoreDataSourceImpl | getSellTransaction | error: $e');
      return const Left<DbFailure, SellTransactionEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<SellTransactionEntity>>> getAllSellTransactions(
      SellTransactionListQuery sellTransactionListQuery) async {
    try {
      final String? shopId = sellTransactionListQuery.shopId;

      final String? branchId = sellTransactionListQuery.branchId;

      if (shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, List<SellTransactionEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<SellTransactionEntity>? allSellTransactions =
          await iSellTransactionServiceFireStoreDataSource
              .getAllSellTransactions(
        shopId: shopId,
        branchId: branchId,
      );

      if (allSellTransactions != null) {
        return Right<IFailure, List<SellTransactionEntity>>(
            allSellTransactions);
      }

      return const Left<DbFailure, List<SellTransactionEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'SellTransactionRepositoryFireStoreDataSourceImpl | getAllSellTransactions | error: $e');
      return const Left<DbFailure, List<SellTransactionEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
