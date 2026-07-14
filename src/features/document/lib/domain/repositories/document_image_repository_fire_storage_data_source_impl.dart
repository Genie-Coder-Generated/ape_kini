import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:document/applications/data/models/document_image_data.dart';
import 'package:document/data/data_sources/fire_storage_data_sources/i_data_sources/i_document_image_service.dart';
import 'package:document/data/data_sources/fire_store_data_sources/i_data_sources/i_document_service_fire_store_data_source.dart';
import 'package:document/data/models/document_model.dart';
import 'package:document/domain/repositories/i_repositories/i_document_image_repository.dart';

class DocumentImageRepositoryFireStorageDataSourceImpl
    extends IDocumentImageRepository {
  DocumentImageRepositoryFireStorageDataSourceImpl({
    required this.iDocumentImageService,
    required this.iDocumentServiceFireStoreDataSource,
  });

  final IDocumentImageService iDocumentImageService;
  final IDocumentServiceFireStoreDataSource iDocumentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadDocumentImage(
      DocumentImageData documentImageData) async {
    try {
      final String riderId = documentImageData.riderId;

      final XFile pickedFile = documentImageData.pickedFile;

      final String? documentId = documentImageData.documentId;
      final void Function(double progress)? onProgress =
          documentImageData.onProgress;

      debugPrint(
          'DocumentImageRepositoryFireStorageDataSourceImpl | uploadDocumentImage | documentId:$documentId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iDocumentImageService.uploadDocumentImage(
        pickedFile: pickedFile,
        fileName: documentId,
        riderId: riderId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      DocumentModel documentModel = DocumentModel(
        id: documentId,
      );

      bool isUpdated = await iDocumentServiceFireStoreDataSource.updateDocument(
        document: documentModel,
        riderId: riderId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'DocumentImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDocumentImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iDocumentImageService.deleteDocumentImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'DocumentImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
