import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/domain/repositories/i_repositories/i_inventory_adjustment_repository.dart';

class UpdateInventoryAdjustment
    implements IEitherUseCase<bool, InventoryAdjustmentFormData> {
  final IInventoryAdjustmentRepository _iInventoryAdjustmentRepository;

  UpdateInventoryAdjustment(this._iInventoryAdjustmentRepository);

  @override
  Future<Either<IFailure, bool>> call(
          InventoryAdjustmentFormData params) async =>
      _iInventoryAdjustmentRepository.updateInventoryAdjustment(params);
}
