import 'package:document/applications/data/models/document_image_data.dart';
import 'package:document/constants/document_txt_const.dart';
import 'package:document/domain/usecases/delete_document_image.dart';
import 'package:document/domain/usecases/upload_document_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class DocumentImageManager {
  final DeleteDocumentImage deleteDocumentImage;
  final UploadDocumentImage uploadDocumentImage;

  DocumentImageManager({
    required this.uploadDocumentImage,
    required this.deleteDocumentImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required DocumentImageData documentImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadDocumentImage(documentImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: DocumentTxtConst.documentImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteDocumentImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
