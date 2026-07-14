import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/domain/repositories/i_repositories/i_inventory_repository.dart';
import 'package:inventory/applications/data/models/inventory_query.dart';

class GetInventory implements IEitherUseCase<InventoryEntity, InventoryQuery> {
  final IInventoryRepository _iInventoryRepository;

  GetInventory(this._iInventoryRepository);

  @override
  Future<Either<IFailure, InventoryEntity>> call(InventoryQuery params) async =>
      _iInventoryRepository.getInventory(params);
}
