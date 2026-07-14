import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/data/models/product_category_list_query.dart';
import 'package:product_category/applications/data/models/product_category_query.dart';

import '../../entities/product_category_entity.dart';

abstract class IProductCategoryRepository {
  Future<Either<IFailure, String>> saveProductCategory(
      ProductCategoryFormData productCategoryFormData);
  Future<Either<IFailure, bool>> updateProductCategory(
      ProductCategoryFormData productCategoryFormData);
  Future<Either<IFailure, bool>> deleteProductCategory(
      ProductCategoryDeleteData productCategoryDeleteData);
  Future<Either<IFailure, ProductCategoryEntity>> getProductCategory(
      ProductCategoryQuery productCategoryQuery);

  Option<Stream<List<ProductCategoryEntity>>> getStreamAllProductCategories(
      ProductCategoryListQuery productCategoryListQuery);
}
