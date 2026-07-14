import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/domain/repositories/i_repositories/i_order_repository.dart';

class DeleteOrder implements IEitherUseCase<bool, OrderDeleteData> {
  final IOrderRepository _iOrderRepository;

  DeleteOrder(this._iOrderRepository);

  @override
  Future<Either<IFailure, bool>> call(OrderDeleteData params) async =>
      _iOrderRepository.deleteOrder(params);
}
