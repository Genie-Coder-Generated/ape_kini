import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/domain/repositories/i_repositories/i_inventory_repository.dart';

class DeleteInventory implements IEitherUseCase<bool, InventoryDeleteData> {
  final IInventoryRepository _iInventoryRepository;

  DeleteInventory(this._iInventoryRepository);

  @override
  Future<Either<IFailure, bool>> call(InventoryDeleteData params) async =>
      _iInventoryRepository.deleteInventory(params);
}
