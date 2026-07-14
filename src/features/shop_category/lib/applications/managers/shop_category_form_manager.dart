import 'package:shop_category/data/enums/business_type.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class ShopCategoryFormManager {
  ShopCategoryFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.businessTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final EnumOptionCubit<BusinessType> businessTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  EnumOptionCubit<BusinessType> get businessTypeCubit => businessTypeFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  BusinessType? get businessType =>
      businessTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      imgUrlFieldCubit.validate(force: isCreating),
      nameFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    businessTypeFieldCubit.unSelectOption();

    debugPrint('ShopCategoryFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n businessType: ${businessTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ShopCategoryEntity from form -------
  ShopCategoryEntity? getShopCategoryEntity({
    String? shopCategoryId,
  }) {
    // Validation is only required if creating a new shopCategory
    final bool isCreating = shopCategoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShopCategoryEntity(
      id: shopCategoryId,
      imgUrl: imgUrl,
      name: name,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      businessType: businessType,
    );
  }
}
