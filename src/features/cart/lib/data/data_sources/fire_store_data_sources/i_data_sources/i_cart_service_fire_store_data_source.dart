import 'package:cart/data/models/cart_model.dart';
import 'package:cart/domain/entities/cart_entity.dart';

abstract class ICartServiceFireStoreDataSource {
  Future<String?> saveCart({
    required CartModel cart,
    required String userId,
  });

  Future<bool> updateCart({
    required CartModel cart,
    required String userId,
  });

  Future<bool> deleteCart({
    required String cartId,
    required String userId,
  });

  Future<CartEntity?> getCart({
    required String cartId,
    required String userId,
  });

  Stream<List<CartEntity>>? getStreamAllCarts({
    required String userId,
  });
}
