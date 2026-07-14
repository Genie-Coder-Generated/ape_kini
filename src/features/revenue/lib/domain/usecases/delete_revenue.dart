import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/domain/repositories/i_repositories/i_revenue_repository.dart';

class DeleteRevenue implements IEitherUseCase<bool, RevenueDeleteData> {
  final IRevenueRepository _iRevenueRepository;

  DeleteRevenue(this._iRevenueRepository);

  @override
  Future<Either<IFailure, bool>> call(RevenueDeleteData params) async =>
      _iRevenueRepository.deleteRevenue(params);
}
