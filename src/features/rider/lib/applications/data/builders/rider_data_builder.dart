import 'package:cross_file/cross_file.dart';
import 'package:rider/applications/data/models/rider_delete_image.dart';
import 'package:rider/applications/data/models/rider_image_data.dart';

import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/domain/entities/rider_entity.dart';

import 'i_builder/i_rider_data_builder.dart';

class RiderDataBuilder implements IRiderDataBuilder {
  const RiderDataBuilder();

  @override
  RiderFormData? buildFormData({
    required RiderEntity? riderEntity,
    XFile? pickedFile,
  }) {
    if (riderEntity == null) {
      return null;
    }

    return RiderFormData(
      riderEntity: riderEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  RiderDeleteData? buildDeleteData({
    required String? riderId,
    String? imgUrl,
  }) {
    if (riderId == null) {
      return null;
    }

    return RiderDeleteData(
      riderId: riderId,
      imgUrl: imgUrl,
    );
  }

  @override
  RiderImageData? buildImageData({
    required String? riderId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (riderId == null || pickedFile == null) {
      return null;
    }

    return RiderImageData(
      riderId: riderId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  RiderDeleteImage? buildDeleteImage({
    required String? riderId,
    String? imgUrl,
  }) {
    if (riderId == null) {
      return null;
    }

    return RiderDeleteImage(
      riderId: riderId,
      imgUrl: imgUrl,
    );
  }
}
