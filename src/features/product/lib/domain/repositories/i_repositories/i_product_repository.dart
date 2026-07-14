import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/data/models/product_list_query.dart';
import 'package:product/applications/data/models/product_query.dart';

import '../../entities/product_entity.dart';

abstract class IProductRepository {
  Future<Either<IFailure, String>> saveProduct(ProductFormData productFormData);
  Future<Either<IFailure, bool>> updateProduct(ProductFormData productFormData);
  Future<Either<IFailure, bool>> deleteProduct(
      ProductDeleteData productDeleteData);
  Future<Either<IFailure, ProductEntity>> getProduct(ProductQuery productQuery);

  Option<Stream<List<ProductEntity>>> getStreamAllProducts(
      ProductListQuery productListQuery);
}
