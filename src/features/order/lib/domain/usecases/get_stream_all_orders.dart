import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/domain/repositories/i_repositories/i_order_repository.dart';
import 'package:order/applications/data/models/order_list_query.dart';

class GetStreamAllOrders
    implements IOptionStreamUseCase<List<OrderEntity>, OrderListQuery> {
  final IOrderRepository _iOrderRepository;

  GetStreamAllOrders(this._iOrderRepository);

  @override
  Option<Stream<List<OrderEntity>>> call(OrderListQuery params) =>
      _iOrderRepository.getStreamAllOrders(params);
}
