import 'package:cross_file/cross_file.dart';
import 'package:rider/applications/data/models/rider_delete_image.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';

import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/domain/entities/rider_entity.dart';

abstract class IRiderDataBuilder {
  /// Builds form data for saving or updating
  RiderFormData? buildFormData({
    required RiderEntity? riderEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  RiderDeleteData? buildDeleteData({
    required String? riderId,
    String? imgUrl,
  });

  /// Builds image upload request data
  RiderImageData? buildImageData({
    required String? riderId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  RiderDeleteImage? buildDeleteImage({
    required String? riderId,
    String? imgUrl,
  });
}
