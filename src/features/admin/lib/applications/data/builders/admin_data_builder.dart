import 'package:cross_file/cross_file.dart';
import 'package:admin/applications/data/models/admin_delete_image.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';

import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/domain/entities/admin_entity.dart';

import 'i_builder/i_admin_data_builder.dart';

class AdminDataBuilder implements IAdminDataBuilder {
  const AdminDataBuilder();

  @override
  AdminFormData? buildFormData({
    required AdminEntity? adminEntity,
    XFile? pickedFile,
  }) {
    if (adminEntity == null) {
      return null;
    }

    return AdminFormData(
      adminEntity: adminEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  AdminDeleteData? buildDeleteData({
    required String? adminId,
    String? imgUrl,
  }) {
    if (adminId == null) {
      return null;
    }

    return AdminDeleteData(
      adminId: adminId,
      imgUrl: imgUrl,
    );
  }

  @override
  AdminImageData? buildImageData({
    required String? adminId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (adminId == null || pickedFile == null) {
      return null;
    }

    return AdminImageData(
      adminId: adminId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  AdminDeleteImage? buildDeleteImage({
    required String? adminId,
    String? imgUrl,
  }) {
    if (adminId == null) {
      return null;
    }

    return AdminDeleteImage(
      adminId: adminId,
      imgUrl: imgUrl,
    );
  }
}
