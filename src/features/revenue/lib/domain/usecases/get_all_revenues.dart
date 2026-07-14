import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/revenue_entity.dart';
import '../repositories/i_repositories/i_revenue_repository.dart';
import 'package:revenue/applications/data/models/revenue_list_query.dart';

class GetAllRevenues
    implements IEitherUseCase<List<RevenueEntity>, RevenueListQuery> {
  final IRevenueRepository _iRevenueRepository;

  GetAllRevenues(this._iRevenueRepository);

  @override
  Future<Either<IFailure, List<RevenueEntity>>> call(
          RevenueListQuery params) async =>
      _iRevenueRepository.getAllRevenues(params);
}
