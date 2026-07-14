import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/domain/repositories/i_repositories/i_inventory_adjustment_repository.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_list_query.dart';

class GetStreamAllInventoryAdjustments
    implements
        IOptionStreamUseCase<List<InventoryAdjustmentEntity>,
            InventoryAdjustmentListQuery> {
  final IInventoryAdjustmentRepository _iInventoryAdjustmentRepository;

  GetStreamAllInventoryAdjustments(this._iInventoryAdjustmentRepository);

  @override
  Option<Stream<List<InventoryAdjustmentEntity>>> call(
          InventoryAdjustmentListQuery params) =>
      _iInventoryAdjustmentRepository.getStreamAllInventoryAdjustments(params);
}
