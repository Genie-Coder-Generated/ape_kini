import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:document/constants/document_fire_storage_path_const.dart';
import 'package:document/constants/document_txt_const.dart';
import 'package:document/data/data_sources/fire_storage_data_sources/i_data_sources/i_document_image_service.dart';

class DocumentImageServiceFireStorageDataSourceImpl
    implements IDocumentImageService {
  DocumentImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadDocumentImage({
    String? fileName,
    required String riderId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          DocumentFireStoragePathConst.documentCollection(
        riderId: riderId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: DocumentTxtConst.documentImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'DocumentImageServiceFireStorageDataSourceImpl | uploadDocumentImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteDocumentImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: DocumentTxtConst.documentDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'DocumentImageServiceFireStorageDataSourceImpl | deleteDocumentImage | Error: $e');
      return false;
    }
  }
}
