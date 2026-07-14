import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:inventory_adjustment/domain/entities/inventory_adjustment_entity.dart';
import 'package:inventory_adjustment/domain/repositories/i_repositories/i_inventory_adjustment_repository.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_query.dart';

class GetInventoryAdjustment
    implements
        IEitherUseCase<InventoryAdjustmentEntity, InventoryAdjustmentQuery> {
  final IInventoryAdjustmentRepository _iInventoryAdjustmentRepository;

  GetInventoryAdjustment(this._iInventoryAdjustmentRepository);

  @override
  Future<Either<IFailure, InventoryAdjustmentEntity>> call(
          InventoryAdjustmentQuery params) async =>
      _iInventoryAdjustmentRepository.getInventoryAdjustment(params);
}
