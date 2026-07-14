import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/domain/repositories/i_repositories/i_inventory_adjustment_repository.dart';

class DeleteInventoryAdjustment
    implements IEitherUseCase<bool, InventoryAdjustmentDeleteData> {
  final IInventoryAdjustmentRepository _iInventoryAdjustmentRepository;

  DeleteInventoryAdjustment(this._iInventoryAdjustmentRepository);

  @override
  Future<Either<IFailure, bool>> call(
          InventoryAdjustmentDeleteData params) async =>
      _iInventoryAdjustmentRepository.deleteInventoryAdjustment(params);
}
