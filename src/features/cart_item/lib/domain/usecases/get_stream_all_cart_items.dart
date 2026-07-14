import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';
import 'package:cart_item/applications/data/models/cart_item_list_query.dart';

class GetStreamAllCartItems
    implements IOptionStreamUseCase<List<CartItemEntity>, CartItemListQuery> {
  final ICartItemRepository _iCartItemRepository;

  GetStreamAllCartItems(this._iCartItemRepository);

  @override
  Option<Stream<List<CartItemEntity>>> call(CartItemListQuery params) =>
      _iCartItemRepository.getStreamAllCartItems(params);
}
