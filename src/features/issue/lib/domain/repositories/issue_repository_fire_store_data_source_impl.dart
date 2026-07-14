import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:issue/applications/data/models/issue_form_data.dart';
import 'package:issue/applications/data/models/issue_delete_data.dart';
import 'package:issue/applications/data/models/issue_list_query.dart';
import 'package:issue/applications/data/models/issue_query.dart';
import 'package:issue/data/data_sources/fire_store_data_sources/i_data_sources/i_issue_service_fire_store_data_source.dart';

import '../../data/models/issue_model.dart';
import '../entities/issue_entity.dart';
import 'i_repositories/i_issue_repository.dart';

class IssueRepositoryFireStoreDataSourceImpl implements IIssueRepository {
  IssueRepositoryFireStoreDataSourceImpl(
      {required this.iIssueServiceFireStoreDataSource});

  final IIssueServiceFireStoreDataSource iIssueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveIssue(
      IssueFormData issueFormData) async {
    try {
      IssueEntity issueEntity = issueFormData.issueEntity;
      final IssueModel issueModel = IssueModel.fromJson(issueEntity.toJson());

      final String? issueId = await iIssueServiceFireStoreDataSource.saveIssue(
        issue: issueModel,
      );

      if (issueId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(issueId);
    } catch (e) {
      debugPrint(
          'IssueRepositoryFireStoreDataSourceImpl | saveIssue | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateIssue(
      IssueFormData issueFormData) async {
    try {
      IssueEntity issueEntity = issueFormData.issueEntity;
      final IssueModel issueModel = IssueModel.fromJson(issueEntity.toJson());

      bool isUpdated = await iIssueServiceFireStoreDataSource.updateIssue(
        issue: issueModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'IssueRepositoryFireStoreDataSourceImpl | updateIssue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteIssue(
      IssueDeleteData issueDeleteData) async {
    try {
      String issueId = issueDeleteData.issueId;

      bool hasDeleted = await iIssueServiceFireStoreDataSource.deleteIssue(
        issueId: issueId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'IssueRepositoryFireStoreDataSourceImpl | deleteIssue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, IssueEntity>> getIssue(IssueQuery issueQuery) async {
    try {
      final String? issueId = issueQuery.issueId;

      if (issueId == null) {
        return const Left<FireStoreDbFailure, IssueEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final IssueEntity? issue =
          await iIssueServiceFireStoreDataSource.getIssue(
        issueId: issueId,
      );

      if (issue == null) {
        return const Left<DbFailure, IssueEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, IssueEntity>(issue);
    } catch (e) {
      debugPrint(
          'IssueRepositoryFireStoreDataSourceImpl | getIssue | error: $e');
      return const Left<DbFailure, IssueEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<IssueEntity>>> getStreamAllIssues(
      IssueListQuery issueListQuery) {
    try {
      return optionOf<Stream<List<IssueEntity>>>(
          iIssueServiceFireStoreDataSource.getStreamAllIssues());
    } catch (e) {
      debugPrint(
          'IssueRepositoryFireStoreDataSourceImpl | getStreamAllIssues | error: $e');
      return none();
    }
  }
}
