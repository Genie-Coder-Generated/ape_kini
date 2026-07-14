import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_list_query.dart';
import 'package:product_revenue/applications/data/models/product_revenue_query.dart';

import '../../entities/product_revenue_entity.dart';

abstract class IProductRevenueRepository {
  Future<Either<IFailure, String>> saveProductRevenue(
      ProductRevenueFormData productRevenueFormData);
  Future<Either<IFailure, bool>> updateProductRevenue(
      ProductRevenueFormData productRevenueFormData);
  Future<Either<IFailure, bool>> deleteProductRevenue(
      ProductRevenueDeleteData productRevenueDeleteData);
  Future<Either<IFailure, ProductRevenueEntity>> getProductRevenue(
      ProductRevenueQuery productRevenueQuery);

  Future<Either<IFailure, List<ProductRevenueEntity>>> getAllProductRevenues(
      ProductRevenueListQuery productRevenueListQuery);
}
