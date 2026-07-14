import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/domain/repositories/i_repositories/i_order_repository.dart';
import 'package:order/applications/data/models/order_query.dart';

class GetOrder implements IEitherUseCase<OrderEntity, OrderQuery> {
  final IOrderRepository _iOrderRepository;

  GetOrder(this._iOrderRepository);

  @override
  Future<Either<IFailure, OrderEntity>> call(OrderQuery params) async =>
      _iOrderRepository.getOrder(params);
}
