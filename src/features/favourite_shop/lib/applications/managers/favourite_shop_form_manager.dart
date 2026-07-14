import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class FavouriteShopFormManager {
  FavouriteShopFormManager({
    required this.totalDueFieldCubit,
    required this.imgUrlFieldCubit,
    required this.shopNameFieldCubit,
    required this.ratingFieldCubit,
    required this.isOpenSwitchCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit totalDueFieldCubit;

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit shopNameFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final SwitchCubit isOpenSwitchCubit;

  // ------- Getters -------

  TextFieldCubit get totalDueCubit => totalDueFieldCubit;

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get shopNameCubit => shopNameFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  SwitchCubit get isOpenCubit => isOpenSwitchCubit;

  // ------- Value getters -------

  double? get totalDue => totalDueFieldCubit.state.value?.toDouble();

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get shopName => shopNameFieldCubit.state.value;

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  bool? get isOpen => isOpenSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      totalDueFieldCubit.validate(force: isCreating),
      imgUrlFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    totalDueFieldCubit.clear();

    imgUrlFieldCubit.clear();

    shopNameFieldCubit.clear();

    ratingFieldCubit.clear();

    isOpenSwitchCubit.clear();

    debugPrint('FavouriteShopFormManager | clear |'
        '\n totalDue: ${totalDueFieldCubit.state.value}'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n shopName: ${shopNameFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n isOpen: ${isOpenSwitchCubit.state.value}');
  }

  /// ------- Get FavouriteShopEntity from form -------
  FavouriteShopEntity? getFavouriteShopEntity({
    String? favouriteShopId,
    ShopCategoryEntity? shopCategory,
  }) {
    // Validation is only required if creating a new favouriteShop
    final bool isCreating = favouriteShopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return FavouriteShopEntity(
      totalDue: totalDue,
      id: favouriteShopId,
      shopId: favouriteShopId,
      imgUrl: imgUrl,
      shopName: shopName,
      rating: rating,
      isOpen: isOpen,
      addedAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      shopCategory: shopCategory,
    );
  }
}
