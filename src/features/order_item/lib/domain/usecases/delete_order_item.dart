import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/domain/repositories/i_repositories/i_order_item_repository.dart';

class DeleteOrderItem implements IEitherUseCase<bool, OrderItemDeleteData> {
  final IOrderItemRepository _iOrderItemRepository;

  DeleteOrderItem(this._iOrderItemRepository);

  @override
  Future<Either<IFailure, bool>> call(OrderItemDeleteData params) async =>
      _iOrderItemRepository.deleteOrderItem(params);
}
