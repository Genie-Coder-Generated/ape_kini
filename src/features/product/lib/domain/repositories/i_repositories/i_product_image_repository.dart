import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product/applications/data/models/product_image_data.dart';

abstract class IProductImageRepository {
  Future<Either<IFailure, String>> uploadProductImage(
      ProductImageData productImageData);
  Future<Either<IFailure, bool>> deleteProductImage(String imgUrl);
}
