import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/domain/repositories/i_repositories/i_selling_unit_revenue_repository.dart';

class UpdateSellingUnitRevenue
    implements IEitherUseCase<bool, SellingUnitRevenueFormData> {
  final ISellingUnitRevenueRepository _iSellingUnitRevenueRepository;

  UpdateSellingUnitRevenue(this._iSellingUnitRevenueRepository);

  @override
  Future<Either<IFailure, bool>> call(
          SellingUnitRevenueFormData params) async =>
      _iSellingUnitRevenueRepository.updateSellingUnitRevenue(params);
}
