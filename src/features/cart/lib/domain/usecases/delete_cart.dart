import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/domain/repositories/i_repositories/i_cart_repository.dart';

class DeleteCart implements IEitherUseCase<bool, CartDeleteData> {
  final ICartRepository _iCartRepository;

  DeleteCart(this._iCartRepository);

  @override
  Future<Either<IFailure, bool>> call(CartDeleteData params) async =>
      _iCartRepository.deleteCart(params);
}
