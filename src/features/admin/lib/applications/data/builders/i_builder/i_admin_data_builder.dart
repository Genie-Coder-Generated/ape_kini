import 'package:cross_file/cross_file.dart';
import 'package:admin/applications/data/models/admin_delete_image.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';

import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/domain/entities/admin_entity.dart';

abstract class IAdminDataBuilder {
  /// Builds form data for saving or updating
  AdminFormData? buildFormData({
    required AdminEntity? adminEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  AdminDeleteData? buildDeleteData({
    required String? adminId,
    String? imgUrl,
  });

  /// Builds image upload request data
  AdminImageData? buildImageData({
    required String? adminId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  AdminDeleteImage? buildDeleteImage({
    required String? adminId,
    String? imgUrl,
  });
}
