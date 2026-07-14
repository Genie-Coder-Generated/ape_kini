import 'package:shop_profile/applications/data/models/shop_profile_delete_data.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'package:shop_profile/domain/usecases/delete_shop_profile.dart';
import 'package:shop_profile/domain/usecases/save_shop_profile.dart';
import 'package:shop_profile/domain/usecases/update_shop_profile.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ShopProfileDataManager {
  final SaveShopProfile saveShopProfile;
  final UpdateShopProfile updateShopProfile;
  final DeleteShopProfile deleteShopProfile;

  ShopProfileDataManager({
    required this.saveShopProfile,
    required this.updateShopProfile,
    required this.deleteShopProfile,
  });

  Future<String?> saveShopProfileInfo({
    required ShopProfileFormData shopProfileFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveShopProfile(
      shopProfileFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ShopProfileTxtConst.shopProfileSavedSuccessfully,
    );
  }

  Future<void> updateShopProfileInfo({
    required ShopProfileFormData shopProfileFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateShopProfile(
      shopProfileFormData,
    );

    eitherResponse.handleReport(
      successMsg: ShopProfileTxtConst.shopProfileUpdatedSuccessfully,
    );
  }

  Future<void> deleteShopProfileInfo({
    required ShopProfileDeleteData shopProfileDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteShopProfile(
      shopProfileDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ShopProfileTxtConst.shopProfileDeletedSuccessfully,
    );
  }
}
