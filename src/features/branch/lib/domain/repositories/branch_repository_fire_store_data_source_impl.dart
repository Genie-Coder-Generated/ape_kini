import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/data/models/branch_list_query.dart';
import 'package:branch/applications/data/models/branch_query.dart';
import 'package:branch/data/data_sources/fire_store_data_sources/i_data_sources/i_branch_service_fire_store_data_source.dart';

import '../../data/models/branch_model.dart';
import '../entities/branch_entity.dart';
import 'i_repositories/i_branch_repository.dart';

class BranchRepositoryFireStoreDataSourceImpl implements IBranchRepository {
  BranchRepositoryFireStoreDataSourceImpl(
      {required this.iBranchServiceFireStoreDataSource});

  final IBranchServiceFireStoreDataSource iBranchServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveBranch(
      BranchFormData branchFormData) async {
    try {
      BranchEntity branchEntity = branchFormData.branchEntity;
      final BranchModel branchModel =
          BranchModel.fromJson(branchEntity.toJson());

      final String shopId = branchFormData.shopId;

      final String? branchId =
          await iBranchServiceFireStoreDataSource.saveBranch(
        branch: branchModel,
        shopId: shopId,
      );

      if (branchId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(branchId);
    } catch (e) {
      debugPrint(
          'BranchRepositoryFireStoreDataSourceImpl | saveBranch | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateBranch(
      BranchFormData branchFormData) async {
    try {
      BranchEntity branchEntity = branchFormData.branchEntity;
      final BranchModel branchModel =
          BranchModel.fromJson(branchEntity.toJson());

      final String shopId = branchFormData.shopId;

      bool isUpdated = await iBranchServiceFireStoreDataSource.updateBranch(
        branch: branchModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'BranchRepositoryFireStoreDataSourceImpl | updateBranch | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteBranch(
      BranchDeleteData branchDeleteData) async {
    try {
      String branchId = branchDeleteData.branchId;

      String shopId = branchDeleteData.shopId;

      bool hasDeleted = await iBranchServiceFireStoreDataSource.deleteBranch(
        branchId: branchId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'BranchRepositoryFireStoreDataSourceImpl | deleteBranch | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, BranchEntity>> getBranch(
      BranchQuery branchQuery) async {
    try {
      final String? branchId = branchQuery.branchId;

      final String? shopId = branchQuery.shopId;

      if (branchId == null || shopId == null) {
        return const Left<FireStoreDbFailure, BranchEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final BranchEntity? branch =
          await iBranchServiceFireStoreDataSource.getBranch(
        branchId: branchId,
        shopId: shopId,
      );

      if (branch == null) {
        return const Left<DbFailure, BranchEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, BranchEntity>(branch);
    } catch (e) {
      debugPrint(
          'BranchRepositoryFireStoreDataSourceImpl | getBranch | error: $e');
      return const Left<DbFailure, BranchEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<BranchEntity>>> getStreamAllBranchs(
      BranchListQuery branchListQuery) {
    try {
      final String? shopId = branchListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<BranchEntity>>>(
          iBranchServiceFireStoreDataSource.getStreamAllBranchs(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'BranchRepositoryFireStoreDataSourceImpl | getStreamAllBranchs | error: $e');
      return none();
    }
  }
}
