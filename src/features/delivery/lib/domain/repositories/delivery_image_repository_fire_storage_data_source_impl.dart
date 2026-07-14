import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';
import 'package:delivery/data/data_sources/fire_storage_data_sources/i_data_sources/i_delivery_image_service.dart';
import 'package:delivery/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_service_fire_store_data_source.dart';
import 'package:delivery/data/models/delivery_model.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_image_repository.dart';

class DeliveryImageRepositoryFireStorageDataSourceImpl
    extends IDeliveryImageRepository {
  DeliveryImageRepositoryFireStorageDataSourceImpl({
    required this.iDeliveryImageService,
    required this.iDeliveryServiceFireStoreDataSource,
  });

  final IDeliveryImageService iDeliveryImageService;
  final IDeliveryServiceFireStoreDataSource iDeliveryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadDeliveryImage(
      DeliveryImageData deliveryImageData) async {
    try {
      final String shopId = deliveryImageData.shopId;

      final String branchId = deliveryImageData.branchId;

      final XFile pickedFile = deliveryImageData.pickedFile;

      final String? deliveryId = deliveryImageData.deliveryId;
      final void Function(double progress)? onProgress =
          deliveryImageData.onProgress;

      debugPrint(
          'DeliveryImageRepositoryFireStorageDataSourceImpl | uploadDeliveryImage | deliveryId:$deliveryId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iDeliveryImageService.uploadDeliveryImage(
        pickedFile: pickedFile,
        fileName: deliveryId,
        shopId: shopId,
        branchId: branchId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      DeliveryModel deliveryModel = DeliveryModel(
        id: deliveryId,
      );

      bool isUpdated = await iDeliveryServiceFireStoreDataSource.updateDelivery(
        delivery: deliveryModel,
        shopId: shopId,
        branchId: branchId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'DeliveryImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDeliveryImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iDeliveryImageService.deleteDeliveryImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'DeliveryImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
