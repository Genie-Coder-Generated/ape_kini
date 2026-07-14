import 'package:cross_file/cross_file.dart';
import 'package:staff/applications/data/models/staff_delete_image.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';

import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/domain/entities/staff_entity.dart';

import 'i_builder/i_staff_data_builder.dart';

class StaffDataBuilder implements IStaffDataBuilder {
  const StaffDataBuilder();

  @override
  StaffFormData? buildFormData({
    required StaffEntity? staffEntity,
    XFile? pickedFile,
    required String? shopId,
  }) {
    if (staffEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return StaffFormData(
      staffEntity: staffEntity,
      pickedFile: pickedFile,
      shopId: shopId,
    );
  }

  @override
  StaffDeleteData? buildDeleteData({
    required String? staffId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (staffId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return StaffDeleteData(
      staffId: staffId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }

  @override
  StaffImageData? buildImageData({
    required String? staffId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  }) {
    if (staffId == null ||
        shopId == null ||
        shopId.isEmpty ||
        pickedFile == null) {
      return null;
    }

    return StaffImageData(
      staffId: staffId,
      pickedFile: pickedFile,
      onProgress: onProgress,
      shopId: shopId,
    );
  }

  @override
  StaffDeleteImage? buildDeleteImage({
    required String? staffId,
    String? imgUrl,
    required String? shopId,
  }) {
    if (staffId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return StaffDeleteImage(
      staffId: staffId,
      imgUrl: imgUrl,
      shopId: shopId,
    );
  }
}
