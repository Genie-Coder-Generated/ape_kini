import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_list_query.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_query.dart';

import '../../entities/product_sub_category_entity.dart';

abstract class IProductSubCategoryRepository {
  Future<Either<IFailure, String>> saveProductSubCategory(
      ProductSubCategoryFormData productSubCategoryFormData);
  Future<Either<IFailure, bool>> updateProductSubCategory(
      ProductSubCategoryFormData productSubCategoryFormData);
  Future<Either<IFailure, bool>> deleteProductSubCategory(
      ProductSubCategoryDeleteData productSubCategoryDeleteData);
  Future<Either<IFailure, ProductSubCategoryEntity>> getProductSubCategory(
      ProductSubCategoryQuery productSubCategoryQuery);

  Option<Stream<List<ProductSubCategoryEntity>>>
      getStreamAllProductSubCategories(
          ProductSubCategoryListQuery productSubCategoryListQuery);
}
