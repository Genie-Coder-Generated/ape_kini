import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/applications/data/models/customer_image_data.dart';
import 'package:customer/data/data_sources/fire_storage_data_sources/i_data_sources/i_customer_image_service.dart';
import 'package:customer/data/data_sources/fire_store_data_sources/i_data_sources/i_customer_service_fire_store_data_source.dart';
import 'package:customer/data/models/customer_model.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_image_repository.dart';

class CustomerImageRepositoryFireStorageDataSourceImpl
    extends ICustomerImageRepository {
  CustomerImageRepositoryFireStorageDataSourceImpl({
    required this.iCustomerImageService,
    required this.iCustomerServiceFireStoreDataSource,
  });

  final ICustomerImageService iCustomerImageService;
  final ICustomerServiceFireStoreDataSource iCustomerServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadCustomerImage(
      CustomerImageData customerImageData) async {
    try {
      final String shopId = customerImageData.shopId;

      final XFile pickedFile = customerImageData.pickedFile;

      final String? customerId = customerImageData.customerId;
      final void Function(double progress)? onProgress =
          customerImageData.onProgress;

      debugPrint(
          'CustomerImageRepositoryFireStorageDataSourceImpl | uploadCustomerImage | customerId:$customerId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iCustomerImageService.uploadCustomerImage(
        pickedFile: pickedFile,
        fileName: customerId,
        shopId: shopId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      CustomerModel customerModel = CustomerModel(
        id: customerId,
      );

      bool isUpdated = await iCustomerServiceFireStoreDataSource.updateCustomer(
        customer: customerModel,
        shopId: shopId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'CustomerImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCustomerImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iCustomerImageService.deleteCustomerImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'CustomerImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
