import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'package:shop_category/domain/usecases/delete_shop_category.dart';
import 'package:shop_category/domain/usecases/save_shop_category.dart';
import 'package:shop_category/domain/usecases/update_shop_category.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ShopCategoryDataManager {
  final SaveShopCategory saveShopCategory;
  final UpdateShopCategory updateShopCategory;
  final DeleteShopCategory deleteShopCategory;

  ShopCategoryDataManager({
    required this.saveShopCategory,
    required this.updateShopCategory,
    required this.deleteShopCategory,
  });

  Future<String?> saveShopCategoryInfo({
    required ShopCategoryFormData shopCategoryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveShopCategory(
      shopCategoryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ShopCategoryTxtConst.shopCategorySavedSuccessfully,
    );
  }

  Future<void> updateShopCategoryInfo({
    required ShopCategoryFormData shopCategoryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateShopCategory(
      shopCategoryFormData,
    );

    eitherResponse.handleReport(
      successMsg: ShopCategoryTxtConst.shopCategoryUpdatedSuccessfully,
    );
  }

  Future<void> deleteShopCategoryInfo({
    required ShopCategoryDeleteData shopCategoryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteShopCategory(
      shopCategoryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ShopCategoryTxtConst.shopCategoryDeletedSuccessfully,
    );
  }
}
