import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/domain/repositories/i_repositories/i_revenue_repository.dart';
import 'package:revenue/applications/data/models/revenue_query.dart';

class GetRevenue implements IEitherUseCase<RevenueEntity, RevenueQuery> {
  final IRevenueRepository _iRevenueRepository;

  GetRevenue(this._iRevenueRepository);

  @override
  Future<Either<IFailure, RevenueEntity>> call(RevenueQuery params) async =>
      _iRevenueRepository.getRevenue(params);
}
