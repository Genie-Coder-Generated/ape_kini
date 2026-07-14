import 'package:cross_file/cross_file.dart';
import 'package:document/applications/data/models/document_delete_image.dart';
import 'package:document/applications/data/models/document_image_data.dart';

import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/domain/entities/document_entity.dart';

import 'i_builder/i_document_data_builder.dart';

class DocumentDataBuilder implements IDocumentDataBuilder {
  const DocumentDataBuilder();

  @override
  DocumentFormData? buildFormData({
    required DocumentEntity? documentEntity,
    XFile? pickedFile,
    required String? riderId,
  }) {
    if (documentEntity == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return DocumentFormData(
      documentEntity: documentEntity,
      pickedFile: pickedFile,
      riderId: riderId,
    );
  }

  @override
  DocumentDeleteData? buildDeleteData({
    required String? documentId,
    String? imgUrl,
    required String? riderId,
  }) {
    if (documentId == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return DocumentDeleteData(
      documentId: documentId,
      imgUrl: imgUrl,
      riderId: riderId,
    );
  }

  @override
  DocumentImageData? buildImageData({
    required String? documentId,
    required XFile? pickedFile,
    required String? riderId,
    void Function(double progress)? onProgress,
  }) {
    if (documentId == null ||
        riderId == null ||
        riderId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return DocumentImageData(
      documentId: documentId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      riderId: riderId,
    );
  }

  @override
  DocumentDeleteImage? buildDeleteImage({
    required String? documentId,
    String? imgUrl,
    required String? riderId,
  }) {
    if (documentId == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return DocumentDeleteImage(
      documentId: documentId,
      imgUrl: imgUrl,
      riderId: riderId,
    );
  }
}
