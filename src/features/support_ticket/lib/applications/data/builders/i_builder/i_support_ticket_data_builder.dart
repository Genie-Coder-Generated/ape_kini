import 'package:cross_file/cross_file.dart';
import 'package:support_ticket/applications/data/models/support_ticket_delete_image.dart';
import 'package:support_ticket/applications/data/models/support_ticket_image_data.dart';

import 'package:support_ticket/applications/data/models/support_ticket_delete_data.dart';
import 'package:support_ticket/applications/data/models/support_ticket_form_data.dart';
import 'package:support_ticket/domain/entities/support_ticket_entity.dart';

abstract class ISupportTicketDataBuilder {
  /// Builds form data for saving or updating
  SupportTicketFormData? buildFormData({
    required SupportTicketEntity? supportTicketEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  SupportTicketDeleteData? buildDeleteData({
    required String? supportTicketId,
    String? imgUrl,
  });

  /// Builds image upload request data
  SupportTicketImageData? buildImageData({
    required String? supportTicketId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  SupportTicketDeleteImage? buildDeleteImage({
    required String? supportTicketId,
    String? imgUrl,
  });
}
