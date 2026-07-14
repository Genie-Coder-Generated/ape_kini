import 'package:favourite_shop/applications/data/models/favourite_shop_delete_data.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'package:favourite_shop/domain/usecases/delete_favourite_shop.dart';
import 'package:favourite_shop/domain/usecases/save_favourite_shop.dart';
import 'package:favourite_shop/domain/usecases/update_favourite_shop.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class FavouriteShopDataManager {
  final SaveFavouriteShop saveFavouriteShop;
  final UpdateFavouriteShop updateFavouriteShop;
  final DeleteFavouriteShop deleteFavouriteShop;

  FavouriteShopDataManager({
    required this.saveFavouriteShop,
    required this.updateFavouriteShop,
    required this.deleteFavouriteShop,
  });

  Future<String?> saveFavouriteShopInfo({
    required FavouriteShopFormData favouriteShopFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveFavouriteShop(
      favouriteShopFormData,
    );

    return eitherResponse.handleReport(
      successMsg: FavouriteShopTxtConst.favouriteShopSavedSuccessfully,
    );
  }

  Future<void> updateFavouriteShopInfo({
    required FavouriteShopFormData favouriteShopFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateFavouriteShop(
      favouriteShopFormData,
    );

    eitherResponse.handleReport(
      successMsg: FavouriteShopTxtConst.favouriteShopUpdatedSuccessfully,
    );
  }

  Future<void> deleteFavouriteShopInfo({
    required FavouriteShopDeleteData favouriteShopDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteFavouriteShop(
      favouriteShopDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: FavouriteShopTxtConst.favouriteShopDeletedSuccessfully,
    );
  }
}
