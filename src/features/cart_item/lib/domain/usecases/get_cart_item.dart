import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';
import 'package:cart_item/applications/data/models/cart_item_query.dart';

class GetCartItem implements IEitherUseCase<CartItemEntity, CartItemQuery> {
  final ICartItemRepository _iCartItemRepository;

  GetCartItem(this._iCartItemRepository);

  @override
  Future<Either<IFailure, CartItemEntity>> call(CartItemQuery params) async =>
      _iCartItemRepository.getCartItem(params);
}
