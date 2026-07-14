import 'package:cart_item/applications/data/models/cart_item_delete_data.dart';
import 'package:cart_item/applications/data/models/cart_item_form_data.dart';
import 'package:cart_item/constants/cart_item_txt_const.dart';
import 'package:cart_item/domain/usecases/delete_cart_item.dart';
import 'package:cart_item/domain/usecases/save_cart_item.dart';
import 'package:cart_item/domain/usecases/update_cart_item.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class CartItemDataManager {
  final SaveCartItem saveCartItem;
  final UpdateCartItem updateCartItem;
  final DeleteCartItem deleteCartItem;

  CartItemDataManager({
    required this.saveCartItem,
    required this.updateCartItem,
    required this.deleteCartItem,
  });

  Future<String?> saveCartItemInfo({
    required CartItemFormData cartItemFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveCartItem(
      cartItemFormData,
    );

    return eitherResponse.handleReport(
      successMsg: CartItemTxtConst.cartItemSavedSuccessfully,
    );
  }

  Future<void> updateCartItemInfo({
    required CartItemFormData cartItemFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateCartItem(
      cartItemFormData,
    );

    eitherResponse.handleReport(
      successMsg: CartItemTxtConst.cartItemUpdatedSuccessfully,
    );
  }

  Future<void> deleteCartItemInfo({
    required CartItemDeleteData cartItemDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteCartItem(
      cartItemDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: CartItemTxtConst.cartItemDeletedSuccessfully,
    );
  }
}
