import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:branch/constants/branch_fire_store_path_const.dart';
import 'i_data_sources/i_branch_service_fire_store_data_source.dart';

import '../../../domain/entities/branch_entity.dart';
import '../../models/branch_model.dart';

class BranchServiceFireStoreDataSourceImpl
    implements IBranchServiceFireStoreDataSource {
  BranchServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveBranch({
    required BranchModel branch,
    required String shopId,
  }) async {
    try {
      final String collectionPath = BranchFireStorePathConst.branchCollection(
        shopId: shopId,
      );

      final String? branchId = await iFireStoreDbCrudService.saveDocument(
        data: branch.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Branch Saved Successfully',
      );
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | saveBranch | branchId: $branchId');

      if (branchId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: BranchModel(id: branchId).toJson(),
          collectionPath: collectionPath,
          id: branchId,
        );
        return branchId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | saveBranch | Error saving Branch: $e');
      return null;
    }
  }

  @override
  Future<bool> updateBranch({
    required BranchModel branch,
    required String shopId,
  }) async {
    try {
      final String? branchId = branch.id;

      if (branchId != null) {
        final String collectionPath = BranchFireStorePathConst.branchCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: branch.toJson(),
          collectionPath: collectionPath,
          id: branchId,
          successTxt: 'Branch updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | updateBranch | Error updating Branch: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteBranch({
    required String branchId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = BranchFireStorePathConst.branchCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: branchId,
        successTxt: 'Branch deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | deleteBranch | Error deleting Branch: $e');
      return false;
    }
  }

  @override
  Future<BranchEntity?> getBranch({
    required String branchId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = BranchFireStorePathConst.branchById(
        branchId: branchId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: branchId);

      return json != null ? BranchModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | getBranch | error: $e');
      return null;
    }
  }

  @override
  Stream<List<BranchEntity>>? getStreamAllBranchs({
    required String shopId,
  }) {
    try {
      final String collectionPath = BranchFireStorePathConst.branchCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => BranchModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'BranchServiceFireStoreDataSourceImpl | getStreamAllBranchs | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
