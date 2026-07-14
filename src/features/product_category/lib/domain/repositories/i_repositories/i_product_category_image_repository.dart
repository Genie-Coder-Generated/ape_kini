import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';

abstract class IProductCategoryImageRepository {
  Future<Either<IFailure, String>> uploadProductCategoryImage(
      ProductCategoryImageData productCategoryImageData);
  Future<Either<IFailure, bool>> deleteProductCategoryImage(String imgUrl);
}
