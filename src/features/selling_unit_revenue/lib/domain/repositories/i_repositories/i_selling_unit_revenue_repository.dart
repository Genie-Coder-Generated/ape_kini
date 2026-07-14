import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_list_query.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_query.dart';

import '../../entities/selling_unit_revenue_entity.dart';

abstract class ISellingUnitRevenueRepository {
  Future<Either<IFailure, String>> saveSellingUnitRevenue(
      SellingUnitRevenueFormData sellingUnitRevenueFormData);
  Future<Either<IFailure, bool>> updateSellingUnitRevenue(
      SellingUnitRevenueFormData sellingUnitRevenueFormData);
  Future<Either<IFailure, bool>> deleteSellingUnitRevenue(
      SellingUnitRevenueDeleteData sellingUnitRevenueDeleteData);
  Future<Either<IFailure, SellingUnitRevenueEntity>> getSellingUnitRevenue(
      SellingUnitRevenueQuery sellingUnitRevenueQuery);

  Future<Either<IFailure, List<SellingUnitRevenueEntity>>>
      getAllSellingUnitRevenues(
          SellingUnitRevenueListQuery sellingUnitRevenueListQuery);
}
