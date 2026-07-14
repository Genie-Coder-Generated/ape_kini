import 'package:cart_item/data/models/cart_item_model.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';

abstract class ICartItemServiceFireStoreDataSource {
  Future<String?> saveCartItem({
    required CartItemModel cartItem,
    required String userId,
    required String shopId,
  });

  Future<bool> updateCartItem({
    required CartItemModel cartItem,
    required String userId,
    required String shopId,
  });

  Future<bool> deleteCartItem({
    required String cartItemId,
    required String userId,
    required String shopId,
  });

  Future<CartItemEntity?> getCartItem({
    required String cartItemId,
    required String userId,
    required String shopId,
  });

  Stream<List<CartItemEntity>>? getStreamAllCartItems({
    required String userId,
    required String shopId,
  });
}
