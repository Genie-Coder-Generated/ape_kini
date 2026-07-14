import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/applications/data/models/cash_delete_data.dart';
import 'package:cash/applications/data/models/cash_list_query.dart';
import 'package:cash/applications/data/models/cash_query.dart';
import 'package:cash/data/data_sources/fire_store_data_sources/i_data_sources/i_cash_service_fire_store_data_source.dart';

import '../../data/models/cash_model.dart';
import '../entities/cash_entity.dart';
import 'i_repositories/i_cash_repository.dart';

class CashRepositoryFireStoreDataSourceImpl implements ICashRepository {
  CashRepositoryFireStoreDataSourceImpl(
      {required this.iCashServiceFireStoreDataSource});

  final ICashServiceFireStoreDataSource iCashServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveCash(CashFormData cashFormData) async {
    try {
      CashEntity cashEntity = cashFormData.cashEntity;
      final CashModel cashModel = CashModel.fromJson(cashEntity.toJson());

      final String shopId = cashFormData.shopId;

      final String branchId = cashFormData.branchId;

      final String? cashId = await iCashServiceFireStoreDataSource.saveCash(
        cash: cashModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (cashId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(cashId);
    } catch (e) {
      debugPrint(
          'CashRepositoryFireStoreDataSourceImpl | saveCash | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateCash(CashFormData cashFormData) async {
    try {
      CashEntity cashEntity = cashFormData.cashEntity;
      final CashModel cashModel = CashModel.fromJson(cashEntity.toJson());

      final String shopId = cashFormData.shopId;

      final String branchId = cashFormData.branchId;

      bool isUpdated = await iCashServiceFireStoreDataSource.updateCash(
        cash: cashModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'CashRepositoryFireStoreDataSourceImpl | updateCash | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCash(
      CashDeleteData cashDeleteData) async {
    try {
      String cashId = cashDeleteData.cashId;

      String shopId = cashDeleteData.shopId;

      String branchId = cashDeleteData.branchId;

      bool hasDeleted = await iCashServiceFireStoreDataSource.deleteCash(
        cashId: cashId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'CashRepositoryFireStoreDataSourceImpl | deleteCash | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, CashEntity>> getCash(CashQuery cashQuery) async {
    try {
      final String? cashId = cashQuery.cashId;

      final String? shopId = cashQuery.shopId;

      final String? branchId = cashQuery.branchId;

      if (cashId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, CashEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final CashEntity? cash = await iCashServiceFireStoreDataSource.getCash(
        cashId: cashId,
        shopId: shopId,
        branchId: branchId,
      );

      if (cash == null) {
        return const Left<DbFailure, CashEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, CashEntity>(cash);
    } catch (e) {
      debugPrint('CashRepositoryFireStoreDataSourceImpl | getCash | error: $e');
      return const Left<DbFailure, CashEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<CashEntity>>> getStreamAllCashs(
      CashListQuery cashListQuery) {
    try {
      final String? shopId = cashListQuery.shopId;

      final String? branchId = cashListQuery.branchId;

      if (shopId == null || branchId == null) {
        return none();
      }

      return optionOf<Stream<List<CashEntity>>>(
          iCashServiceFireStoreDataSource.getStreamAllCashs(
        shopId: shopId,
        branchId: branchId,
      ));
    } catch (e) {
      debugPrint(
          'CashRepositoryFireStoreDataSourceImpl | getStreamAllCashs | error: $e');
      return none();
    }
  }
}
