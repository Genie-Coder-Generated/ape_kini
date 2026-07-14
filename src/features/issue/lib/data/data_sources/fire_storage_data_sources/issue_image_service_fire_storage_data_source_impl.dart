import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:issue/constants/issue_fire_storage_path_const.dart';
import 'package:issue/constants/issue_txt_const.dart';
import 'package:issue/data/data_sources/fire_storage_data_sources/i_data_sources/i_issue_image_service.dart';

class IssueImageServiceFireStorageDataSourceImpl implements IIssueImageService {
  IssueImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadIssueImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = IssueFireStoragePathConst.issueCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: IssueTxtConst.issueImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'IssueImageServiceFireStorageDataSourceImpl | uploadIssueImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteIssueImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: IssueTxtConst.issueDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'IssueImageServiceFireStorageDataSourceImpl | deleteIssueImage | Error: $e');
      return false;
    }
  }
}
