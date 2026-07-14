import 'package:cross_file/cross_file.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_image.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';

import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

import 'i_builder/i_support_ticket_data_builder.dart';

class SupportTicketDataBuilder implements ISupportTicketDataBuilder {
  const SupportTicketDataBuilder();

  @override
  SupportTicketFormData? buildFormData({
    required SupportTicketEntity? supportTicketEntity,
    XFile? pickedFile,
  }) {
    if (supportTicketEntity == null) {
      return null;
    }

    return SupportTicketFormData(
      supportTicketEntity: supportTicketEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  SupportTicketDeleteData? buildDeleteData({
    required String? supportTicketId,
    String? imgUrl,
  }) {
    if (supportTicketId == null) {
      return null;
    }

    return SupportTicketDeleteData(
      supportTicketId: supportTicketId,
      imgUrl: imgUrl,
    );
  }

  @override
  SupportTicketImageData? buildImageData({
    required String? supportTicketId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (supportTicketId == null || pickedFile == null) {
      return null;
    }

    return SupportTicketImageData(
      supportTicketId: supportTicketId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  SupportTicketDeleteImage? buildDeleteImage({
    required String? supportTicketId,
    String? imgUrl,
  }) {
    if (supportTicketId == null) {
      return null;
    }

    return SupportTicketDeleteImage(
      supportTicketId: supportTicketId,
      imgUrl: imgUrl,
    );
  }
}
