import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/domain/repositories/i_repositories/i_order_item_repository.dart';
import 'package:order_item/applications/data/models/order_item_query.dart';

class GetOrderItem implements IEitherUseCase<OrderItemEntity, OrderItemQuery> {
  final IOrderItemRepository _iOrderItemRepository;

  GetOrderItem(this._iOrderItemRepository);

  @override
  Future<Either<IFailure, OrderItemEntity>> call(OrderItemQuery params) async =>
      _iOrderItemRepository.getOrderItem(params);
}
