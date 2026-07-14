import 'package:cross_file/cross_file.dart';
import 'package:due/applications/data/models/due_delete_image.dart';
import 'package:due/applications/data/models/due_image_data.dart';

import 'package:due/applications/data/models/due_delete_data.dart';
import 'package:due/applications/data/models/due_form_data.dart';
import 'package:due/domain/entities/due_entity.dart';

abstract class IDueDataBuilder {
  /// Builds form data for saving or updating
  DueFormData? buildFormData({
    required DueEntity? dueEntity,
    XFile? pickedFile,
    required String? shopId,
    required String? customerId,
  });

  /// Builds delete request data
  DueDeleteData? buildDeleteData({
    required String? dueId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  });

  /// Builds image upload request data
  DueImageData? buildImageData({
    required String? dueId,
    required XFile? pickedFile,
    required String? shopId,
    required String? customerId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  DueDeleteImage? buildDeleteImage({
    required String? dueId,
    String? imgUrl,
    required String? shopId,
    required String? customerId,
  });
}
