import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/selling_unit_revenue_entity.dart';
import '../repositories/i_repositories/i_selling_unit_revenue_repository.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_list_query.dart';

class GetAllSellingUnitRevenues
    implements
        IEitherUseCase<List<SellingUnitRevenueEntity>,
            SellingUnitRevenueListQuery> {
  final ISellingUnitRevenueRepository _iSellingUnitRevenueRepository;

  GetAllSellingUnitRevenues(this._iSellingUnitRevenueRepository);

  @override
  Future<Either<IFailure, List<SellingUnitRevenueEntity>>> call(
          SellingUnitRevenueListQuery params) async =>
      _iSellingUnitRevenueRepository.getAllSellingUnitRevenues(params);
}
