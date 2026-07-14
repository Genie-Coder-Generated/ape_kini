import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:issue/constants/issue_fire_store_path_const.dart';
import 'i_data_sources/i_issue_service_fire_store_data_source.dart';

import '../../../domain/entities/issue_entity.dart';
import '../../models/issue_model.dart';

class IssueServiceFireStoreDataSourceImpl
    implements IIssueServiceFireStoreDataSource {
  IssueServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveIssue({
    required IssueModel issue,
  }) async {
    try {
      final String collectionPath = IssueFireStorePathConst.issueCollection;

      final String? issueId = await iFireStoreDbCrudService.saveDocument(
        data: issue.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Issue Saved Successfully',
      );
      debugPrint(
          'IssueServiceFireStoreDataSourceImpl | saveIssue | issueId: $issueId');

      if (issueId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: IssueModel(id: issueId).toJson(),
          collectionPath: collectionPath,
          id: issueId,
        );
        return issueId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'IssueServiceFireStoreDataSourceImpl | saveIssue | Error saving Issue: $e');
      return null;
    }
  }

  @override
  Future<bool> updateIssue({
    required IssueModel issue,
  }) async {
    try {
      final String? issueId = issue.id;

      if (issueId != null) {
        final String collectionPath = IssueFireStorePathConst.issueCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: issue.toJson(),
          collectionPath: collectionPath,
          id: issueId,
          successTxt: 'Issue updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'IssueServiceFireStoreDataSourceImpl | updateIssue | Error updating Issue: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteIssue({
    required String issueId,
  }) async {
    try {
      final String collectionPath = IssueFireStorePathConst.issueCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: issueId,
        successTxt: 'Issue deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'IssueServiceFireStoreDataSourceImpl | deleteIssue | Error deleting Issue: $e');
      return false;
    }
  }

  @override
  Future<IssueEntity?> getIssue({
    required String issueId,
  }) async {
    try {
      final String collectionPath = IssueFireStorePathConst.issueById(
        issueId: issueId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: issueId);

      return json != null ? IssueModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('IssueServiceFireStoreDataSourceImpl | getIssue | error: $e');
      return null;
    }
  }

  @override
  Stream<List<IssueEntity>>? getStreamAllIssues() {
    try {
      final String collectionPath = IssueFireStorePathConst.issueCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => IssueModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'IssueServiceFireStoreDataSourceImpl | getStreamAllIssues | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'resolvedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
