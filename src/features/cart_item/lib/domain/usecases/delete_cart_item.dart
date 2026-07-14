import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';

class DeleteCartItem implements IEitherUseCase<bool, CartItemDeleteData> {
  final ICartItemRepository _iCartItemRepository;

  DeleteCartItem(this._iCartItemRepository);

  @override
  Future<Either<IFailure, bool>> call(CartItemDeleteData params) async =>
      _iCartItemRepository.deleteCartItem(params);
}
