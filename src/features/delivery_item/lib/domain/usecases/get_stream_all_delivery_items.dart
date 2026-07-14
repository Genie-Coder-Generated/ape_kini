import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/domain/repositories/i_repositories/i_delivery_item_repository.dart';
import 'package:delivery_item/applications/data/models/delivery_item_list_query.dart';

class GetStreamAllDeliveryItems
    implements
        IOptionStreamUseCase<List<DeliveryItemEntity>, DeliveryItemListQuery> {
  final IDeliveryItemRepository _iDeliveryItemRepository;

  GetStreamAllDeliveryItems(this._iDeliveryItemRepository);

  @override
  Option<Stream<List<DeliveryItemEntity>>> call(DeliveryItemListQuery params) =>
      _iDeliveryItemRepository.getStreamAllDeliveryItems(params);
}
