import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/data/models/cart_item_list_query.dart';
import 'package:cart_item/applications/data/models/cart_item_query.dart';

import '../../entities/cart_item_entity.dart';

abstract class ICartItemRepository {
  Future<Either<IFailure, String>> saveCartItem(
      CartItemFormData cartItemFormData);
  Future<Either<IFailure, bool>> updateCartItem(
      CartItemFormData cartItemFormData);
  Future<Either<IFailure, bool>> deleteCartItem(
      CartItemDeleteData cartItemDeleteData);
  Future<Either<IFailure, CartItemEntity>> getCartItem(
      CartItemQuery cartItemQuery);

  Option<Stream<List<CartItemEntity>>> getStreamAllCartItems(
      CartItemListQuery cartItemListQuery);
}
