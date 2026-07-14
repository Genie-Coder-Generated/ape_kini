import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/data/models/revenue_list_query.dart';
import 'package:revenue/applications/data/models/revenue_query.dart';

import '../../entities/revenue_entity.dart';

abstract class IRevenueRepository {
  Future<Either<IFailure, String>> saveRevenue(RevenueFormData revenueFormData);
  Future<Either<IFailure, bool>> updateRevenue(RevenueFormData revenueFormData);
  Future<Either<IFailure, bool>> deleteRevenue(
      RevenueDeleteData revenueDeleteData);
  Future<Either<IFailure, RevenueEntity>> getRevenue(RevenueQuery revenueQuery);

  Future<Either<IFailure, List<RevenueEntity>>> getAllRevenues(
      RevenueListQuery revenueListQuery);
}
