import 'package:cart/applications/data/models/cart_delete_data.dart';
import 'package:cart/applications/data/models/cart_form_data.dart';
import 'package:cart/constants/cart_txt_const.dart';
import 'package:cart/domain/usecases/delete_cart.dart';
import 'package:cart/domain/usecases/save_cart.dart';
import 'package:cart/domain/usecases/update_cart.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class CartDataManager {
  final SaveCart saveCart;
  final UpdateCart updateCart;
  final DeleteCart deleteCart;

  CartDataManager({
    required this.saveCart,
    required this.updateCart,
    required this.deleteCart,
  });

  Future<String?> saveCartInfo({
    required CartFormData cartFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveCart(
      cartFormData,
    );

    return eitherResponse.handleReport(
      successMsg: CartTxtConst.cartSavedSuccessfully,
    );
  }

  Future<void> updateCartInfo({
    required CartFormData cartFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateCart(
      cartFormData,
    );

    eitherResponse.handleReport(
      successMsg: CartTxtConst.cartUpdatedSuccessfully,
    );
  }

  Future<void> deleteCartInfo({
    required CartDeleteData cartDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteCart(
      cartDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: CartTxtConst.cartDeletedSuccessfully,
    );
  }
}
