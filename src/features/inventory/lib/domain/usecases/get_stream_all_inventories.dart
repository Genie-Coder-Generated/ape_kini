import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory/domain/entities/inventory_entity.dart';
import 'package:inventory/domain/repositories/i_repositories/i_inventory_repository.dart';
import 'package:inventory/applications/data/models/inventory_list_query.dart';

class GetStreamAllInventories
    implements IOptionStreamUseCase<List<InventoryEntity>, InventoryListQuery> {
  final IInventoryRepository _iInventoryRepository;

  GetStreamAllInventories(this._iInventoryRepository);

  @override
  Option<Stream<List<InventoryEntity>>> call(InventoryListQuery params) =>
      _iInventoryRepository.getStreamAllInventories(params);
}
