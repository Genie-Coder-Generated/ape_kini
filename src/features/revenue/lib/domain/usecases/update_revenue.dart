import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/domain/repositories/i_repositories/i_revenue_repository.dart';

class UpdateRevenue implements IEitherUseCase<bool, RevenueFormData> {
  final IRevenueRepository _iRevenueRepository;

  UpdateRevenue(this._iRevenueRepository);

  @override
  Future<Either<IFailure, bool>> call(RevenueFormData params) async =>
      _iRevenueRepository.updateRevenue(params);
}
