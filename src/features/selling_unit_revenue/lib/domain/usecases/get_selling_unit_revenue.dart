import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/domain/repositories/i_repositories/i_selling_unit_revenue_repository.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_query.dart';

class GetSellingUnitRevenue
    implements
        IEitherUseCase<SellingUnitRevenueEntity, SellingUnitRevenueQuery> {
  final ISellingUnitRevenueRepository _iSellingUnitRevenueRepository;

  GetSellingUnitRevenue(this._iSellingUnitRevenueRepository);

  @override
  Future<Either<IFailure, SellingUnitRevenueEntity>> call(
          SellingUnitRevenueQuery params) async =>
      _iSellingUnitRevenueRepository.getSellingUnitRevenue(params);
}
