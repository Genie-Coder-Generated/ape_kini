import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';

abstract class IProductSubCategoryImageRepository {
  Future<Either<IFailure, String>> uploadProductSubCategoryImage(
      ProductSubCategoryImageData productSubCategoryImageData);
  Future<Either<IFailure, bool>> deleteProductSubCategoryImage(String imgUrl);
}
