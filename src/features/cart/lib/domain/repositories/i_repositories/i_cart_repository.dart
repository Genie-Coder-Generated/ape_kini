import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/data/models/cart_list_query.dart';
import 'package:cart/applications/data/models/cart_query.dart';

import '../../entities/cart_entity.dart';

abstract class ICartRepository {
  Future<Either<IFailure, String>> saveCart(CartFormData cartFormData);
  Future<Either<IFailure, bool>> updateCart(CartFormData cartFormData);
  Future<Either<IFailure, bool>> deleteCart(CartDeleteData cartDeleteData);
  Future<Either<IFailure, CartEntity>> getCart(CartQuery cartQuery);

  Option<Stream<List<CartEntity>>> getStreamAllCarts(
      CartListQuery cartListQuery);
}
