import 'package:cross_file/cross_file.dart';
import 'package:staff/applications/data/models/staff_delete_image.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';

import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/domain/entities/staff_entity.dart';

abstract class IStaffDataBuilder {
  /// Builds form data for saving or updating
  StaffFormData? buildFormData({
    required StaffEntity? staffEntity,
    XFile? pickedFile,
    required String? shopId,
  });

  /// Builds delete request data
  StaffDeleteData? buildDeleteData({
    required String? staffId,
    String? imgUrl,
    required String? shopId,
  });

  /// Builds image upload request data
  StaffImageData? buildImageData({
    required String? staffId,
    required XFile? pickedFile,
    required String? shopId,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  StaffDeleteImage? buildDeleteImage({
    required String? staffId,
    String? imgUrl,
    required String? shopId,
  });
}
