import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/domain/repositories/i_repositories/i_inventory_repository.dart';

class UpdateInventory implements IEitherUseCase<bool, InventoryFormData> {
  final IInventoryRepository _iInventoryRepository;

  UpdateInventory(this._iInventoryRepository);

  @override
  Future<Either<IFailure, bool>> call(InventoryFormData params) async =>
      _iInventoryRepository.updateInventory(params);
}
