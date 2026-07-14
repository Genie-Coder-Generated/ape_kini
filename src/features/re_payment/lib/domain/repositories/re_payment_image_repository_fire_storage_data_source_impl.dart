import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:re_payment/applications/data/models/re_payment_image_data.dart';
import 'package:re_payment/data/data_sources/fire_storage_data_sources/i_data_sources/i_re_payment_image_service.dart';
import 'package:re_payment/data/data_sources/fire_store_data_sources/i_data_sources/i_re_payment_service_fire_store_data_source.dart';
import 'package:re_payment/data/models/re_payment_model.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_image_repository.dart';

class RePaymentImageRepositoryFireStorageDataSourceImpl
    extends IRePaymentImageRepository {
  RePaymentImageRepositoryFireStorageDataSourceImpl({
    required this.iRePaymentImageService,
    required this.iRePaymentServiceFireStoreDataSource,
  });

  final IRePaymentImageService iRePaymentImageService;
  final IRePaymentServiceFireStoreDataSource
      iRePaymentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadRePaymentImage(
      RePaymentImageData rePaymentImageData) async {
    try {
      final String shopId = rePaymentImageData.shopId;

      final String customerId = rePaymentImageData.customerId;

      final XFile pickedFile = rePaymentImageData.pickedFile;

      final String? rePaymentId = rePaymentImageData.rePaymentId;
      final void Function(double progress)? onProgress =
          rePaymentImageData.onProgress;

      debugPrint(
          'RePaymentImageRepositoryFireStorageDataSourceImpl | uploadRePaymentImage | rePaymentId:$rePaymentId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iRePaymentImageService.uploadRePaymentImage(
        pickedFile: pickedFile,
        fileName: rePaymentId,
        shopId: shopId,
        customerId: customerId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      RePaymentModel rePaymentModel = RePaymentModel(
        id: rePaymentId,
      );

      bool isUpdated =
          await iRePaymentServiceFireStoreDataSource.updateRePayment(
        rePayment: rePaymentModel,
        shopId: shopId,
        customerId: customerId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'RePaymentImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRePaymentImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iRePaymentImageService.deleteRePaymentImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'RePaymentImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
