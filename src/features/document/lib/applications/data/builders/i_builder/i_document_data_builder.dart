import 'package:cross_file/cross_file.dart';
import 'package:document/applications/data/models/document_delete_image.dart';
import 'package:document/applications/data/models/document_image_data.dart';

import 'package:document/applications/data/models/document_delete_data.dart';
import 'package:document/applications/data/models/document_form_data.dart';
import 'package:document/domain/entities/document_entity.dart';

abstract class IDocumentDataBuilder {
  /// Builds form data for saving or updating
  DocumentFormData? buildFormData({
    required DocumentEntity? documentEntity,
    XFile? pickedFile,
    required String? riderId,
  });

  /// Builds delete request data
  DocumentDeleteData? buildDeleteData({
    required String? documentId,
    String? imgUrl,
    required String? riderId,
  });

  /// Builds image upload request data
  DocumentImageData? buildImageData({
    required String? documentId,
    required XFile? pickedFile,
    required String? riderId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  DocumentDeleteImage? buildDeleteImage({
    required String? documentId,
    String? imgUrl,
    required String? riderId,
  });
}
