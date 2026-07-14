import 'package:shop/data/enums/seller_type.dart';

import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class ShopProfileFormManager {
  ShopProfileFormManager({
    required this.galleryFieldCubit,
    required this.logoUrlFieldCubit,
    required this.coverImageFieldCubit,
    required this.shopNameFieldCubit,
    required this.ratingCountFieldCubit,
    required this.deliveryChargeFieldCubit,
    required this.minimumOrderFieldCubit,
    required this.ratingFieldCubit,
    required this.isOpenSwitchCubit,
    required this.isActiveSwitchCubit,
    required this.addressFormManager,
    required this.sellerTypeFieldCubit,
    required this.descriptionFieldCubit,
  });

  // ------- Declare Fields -------

  final List<ImageFieldCubit> galleryFieldCubit;

  final ImageFieldCubit logoUrlFieldCubit;

  final ImageFieldCubit coverImageFieldCubit;

  final TextFieldCubit shopNameFieldCubit;

  final TextFieldCubit ratingCountFieldCubit;

  final TextFieldCubit deliveryChargeFieldCubit;

  final TextFieldCubit minimumOrderFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final SwitchCubit isOpenSwitchCubit;

  final SwitchCubit isActiveSwitchCubit;

  final AddressFormManager addressFormManager;

  final EnumOptionCubit<SellerType> sellerTypeFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  // ------- Getters -------

  List<ImageFieldCubit> get galleryCubit => galleryFieldCubit;

  ImageFieldCubit get logoUrlCubit => logoUrlFieldCubit;

  ImageFieldCubit get coverImageCubit => coverImageFieldCubit;

  TextFieldCubit get shopNameCubit => shopNameFieldCubit;

  TextFieldCubit get ratingCountCubit => ratingCountFieldCubit;

  TextFieldCubit get deliveryChargeCubit => deliveryChargeFieldCubit;

  TextFieldCubit get minimumOrderCubit => minimumOrderFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  SwitchCubit get isOpenCubit => isOpenSwitchCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  AddressFormManager get addressManager => addressFormManager;

  EnumOptionCubit<SellerType> get sellerTypeCubit => sellerTypeFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  // ------- Value getters -------

  List<String>? get gallery => galleryFieldCubit
      .map((cubit) => cubit.state.imageUrl)
      .whereType<String>()
      .toList();
  List<XFile>? get galleryPickedFiles => galleryFieldCubit
      .map((cubit) => cubit.state.pickedFile)
      .whereType<XFile>()
      .toList();

  String? get logoUrl => logoUrlFieldCubit.state.imageUrl;
  XFile? get logoUrlPickedFile => logoUrlFieldCubit.state.pickedFile;

  String? get coverImage => coverImageFieldCubit.state.imageUrl;
  XFile? get coverImagePickedFile => coverImageFieldCubit.state.pickedFile;

  String? get shopName => shopNameFieldCubit.state.value;

  int? get ratingCount => ratingCountFieldCubit.state.value?.toInt();

  double? get deliveryCharge =>
      deliveryChargeFieldCubit.state.value?.toDouble();

  double? get minimumOrder => minimumOrderFieldCubit.state.value?.toDouble();

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  bool? get isOpen => isOpenSwitchCubit.state.value;

  bool? get isActive => isActiveSwitchCubit.state.value;

  AddressEntity? get address => addressFormManager.getAddressEntity();

  SellerType? get sellerType => sellerTypeFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      shopNameFieldCubit.validate(force: isCreating),
      addressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    for (final cubit in galleryFieldCubit) {
      cubit.clear();
    }

    logoUrlFieldCubit.clear();

    coverImageFieldCubit.clear();

    shopNameFieldCubit.clear();

    ratingCountFieldCubit.clear();

    deliveryChargeFieldCubit.clear();

    minimumOrderFieldCubit.clear();

    ratingFieldCubit.clear();

    isOpenSwitchCubit.clear();

    isActiveSwitchCubit.clear();

    addressFormManager.clear();

    sellerTypeFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    debugPrint('ShopProfileFormManager | clear |'
        '\n galleryPickedFiles count: ${galleryPickedFiles?.length ?? 0}'
        '\n logoUrlPickedFile: ${logoUrlFieldCubit.state.pickedFile?.path}'
        '\n coverImagePickedFile: ${coverImageFieldCubit.state.pickedFile?.path}'
        '\n shopName: ${shopNameFieldCubit.state.value}'
        '\n ratingCount: ${ratingCountFieldCubit.state.value}'
        '\n deliveryCharge: ${deliveryChargeFieldCubit.state.value}'
        '\n minimumOrder: ${minimumOrderFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n isOpen: ${isOpenSwitchCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n sellerType: ${sellerTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}');
  }

  /// ------- Get ShopProfileEntity from form -------
  ShopProfileEntity? getShopProfileEntity({
    String? shopProfileId,
  }) {
    // Validation is only required if creating a new shopProfile
    final bool isCreating = shopProfileId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShopProfileEntity(
      gallery: gallery,
      id: shopProfileId,
      logoUrl: logoUrl,
      coverImage: coverImage,
      shopName: shopName,
      ratingCount: ratingCount,
      deliveryCharge: deliveryCharge,
      minimumOrder: minimumOrder,
      rating: rating,
      isOpen: isOpen,
      isActive: isActive,
      updatedAt: DateTime.now(),
      address: address,
      sellerType: sellerType,
      description: description,
    );
  }
}
