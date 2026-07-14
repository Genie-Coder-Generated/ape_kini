import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:issue/applications/data/models/issue_image_data.dart';
import 'package:issue/data/data_sources/fire_storage_data_sources/i_data_sources/i_issue_image_service.dart';
import 'package:issue/data/data_sources/fire_store_data_sources/i_data_sources/i_issue_service_fire_store_data_source.dart';
import 'package:issue/data/models/issue_model.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_image_repository.dart';

class IssueImageRepositoryFireStorageDataSourceImpl
    extends IIssueImageRepository {
  IssueImageRepositoryFireStorageDataSourceImpl({
    required this.iIssueImageService,
    required this.iIssueServiceFireStoreDataSource,
  });

  final IIssueImageService iIssueImageService;
  final IIssueServiceFireStoreDataSource iIssueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadIssueImage(
      IssueImageData issueImageData) async {
    try {
      final XFile pickedFile = issueImageData.pickedFile;

      final String? issueId = issueImageData.issueId;
      final void Function(double progress)? onProgress =
          issueImageData.onProgress;

      debugPrint(
          'IssueImageRepositoryFireStorageDataSourceImpl | uploadIssueImage | issueId:$issueId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iIssueImageService.uploadIssueImage(
        pickedFile: pickedFile,
        fileName: issueId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      IssueModel issueModel = IssueModel(
        id: issueId,
      );

      bool isUpdated = await iIssueServiceFireStoreDataSource.updateIssue(
        issue: issueModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'IssueImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteIssueImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iIssueImageService.deleteIssueImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'IssueImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
