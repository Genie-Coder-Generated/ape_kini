import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';

abstract class IDeliveryImageRepository {
  Future<Either<IFailure, String>> uploadDeliveryImage(
      DeliveryImageData deliveryImageData);
  Future<Either<IFailure, bool>> deleteDeliveryImage(String imgUrl);
}
