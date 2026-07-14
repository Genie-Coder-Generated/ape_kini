import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/domain/repositories/i_repositories/i_order_item_repository.dart';
import 'package:order_item/applications/data/models/order_item_list_query.dart';

class GetStreamAllOrderItems
    implements IOptionStreamUseCase<List<OrderItemEntity>, OrderItemListQuery> {
  final IOrderItemRepository _iOrderItemRepository;

  GetStreamAllOrderItems(this._iOrderItemRepository);

  @override
  Option<Stream<List<OrderItemEntity>>> call(OrderItemListQuery params) =>
      _iOrderItemRepository.getStreamAllOrderItems(params);
}
