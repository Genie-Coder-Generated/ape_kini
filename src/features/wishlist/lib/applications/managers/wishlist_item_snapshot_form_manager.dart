import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:wishlist/domain/entities/wishlist_item_snapshot_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class WishlistItemSnapshotFormManager {
  WishlistItemSnapshotFormManager({
    required this.imgUrlFieldCubit,
    required this.nameFieldCubit,
    required this.priceFieldCubit,
    required this.itemTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit imgUrlFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit priceFieldCubit;

  final EnumOptionCubit<WishlistType> itemTypeFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get imgUrlCubit => imgUrlFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get priceCubit => priceFieldCubit;

  EnumOptionCubit<WishlistType> get itemTypeCubit => itemTypeFieldCubit;

  // ------- Value getters -------

  String? get imgUrl => imgUrlFieldCubit.state.imageUrl;
  XFile? get imgUrlPickedFile => imgUrlFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  double? get price => priceFieldCubit.state.value?.toDouble();

  WishlistType? get itemType => itemTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    imgUrlFieldCubit.clear();

    nameFieldCubit.clear();

    priceFieldCubit.clear();

    itemTypeFieldCubit.unSelectOption();

    debugPrint('WishlistItemSnapshotFormManager | clear |'
        '\n imgUrlPickedFile: ${imgUrlFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n price: ${priceFieldCubit.state.value}'
        '\n itemType: ${itemTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get WishlistItemSnapshotEntity from form -------
  WishlistItemSnapshotEntity? getWishlistItemSnapshotEntity({
    String? wishlistId,
  }) {
    // Validation is only required if creating a new wishlist
    final bool isCreating = wishlistId == null;

    if (!validate(isCreating: isCreating)) return null;

    return WishlistItemSnapshotEntity(
      itemId: wishlistId,
      imgUrl: imgUrl,
      name: name,
      price: price,
      itemType: itemType,
    );
  }
}
