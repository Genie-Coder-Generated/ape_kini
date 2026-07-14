import 'package:shop/applications/data/models/shop_delete_data.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/constants/shop_txt_const.dart';
import 'package:shop/domain/usecases/delete_shop.dart';
import 'package:shop/domain/usecases/save_shop.dart';
import 'package:shop/domain/usecases/update_shop.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ShopDataManager {
  final SaveShop saveShop;
  final UpdateShop updateShop;
  final DeleteShop deleteShop;

  ShopDataManager({
    required this.saveShop,
    required this.updateShop,
    required this.deleteShop,
  });

  Future<String?> saveShopInfo({
    required ShopFormData shopFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveShop(
      shopFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ShopTxtConst.shopSavedSuccessfully,
    );
  }

  Future<void> updateShopInfo({
    required ShopFormData shopFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateShop(
      shopFormData,
    );

    eitherResponse.handleReport(
      successMsg: ShopTxtConst.shopUpdatedSuccessfully,
    );
  }

  Future<void> deleteShopInfo({
    required ShopDeleteData shopDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteShop(
      shopDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ShopTxtConst.shopDeletedSuccessfully,
    );
  }
}
