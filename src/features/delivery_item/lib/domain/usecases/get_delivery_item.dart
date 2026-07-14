import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/domain/repositories/i_repositories/i_delivery_item_repository.dart';
import 'package:delivery_item/applications/data/models/delivery_item_query.dart';

class GetDeliveryItem
    implements IEitherUseCase<DeliveryItemEntity, DeliveryItemQuery> {
  final IDeliveryItemRepository _iDeliveryItemRepository;

  GetDeliveryItem(this._iDeliveryItemRepository);

  @override
  Future<Either<IFailure, DeliveryItemEntity>> call(
          DeliveryItemQuery params) async =>
      _iDeliveryItemRepository.getDeliveryItem(params);
}
