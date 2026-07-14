import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';
import 'package:support_ticket/constants/support_ticket_txt_const.dart';
import 'package:support_ticket/domain/usecases/delete_support_ticket_image.dart';
import 'package:support_ticket/domain/usecases/upload_support_ticket_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class SupportTicketImageManager {
  final DeleteSupportTicketImage deleteSupportTicketImage;
  final UploadSupportTicketImage uploadSupportTicketImage;

  SupportTicketImageManager({
    required this.uploadSupportTicketImage,
    required this.deleteSupportTicketImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required SupportTicketImageData supportTicketImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadSupportTicketImage(supportTicketImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: SupportTicketTxtConst.supportTicketImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteSupportTicketImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
