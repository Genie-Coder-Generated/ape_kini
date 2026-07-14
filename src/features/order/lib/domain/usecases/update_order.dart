import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/domain/repositories/i_repositories/i_order_repository.dart';

class UpdateOrder implements IEitherUseCase<bool, OrderFormData> {
  final IOrderRepository _iOrderRepository;

  UpdateOrder(this._iOrderRepository);

  @override
  Future<Either<IFailure, bool>> call(OrderFormData params) async =>
      _iOrderRepository.updateOrder(params);
}
