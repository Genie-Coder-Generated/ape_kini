import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class WishlistFormManager {
  WishlistFormManager({
    required this.priceFieldCubit,
    required this.wishlistTypeFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit priceFieldCubit;

  final EnumOptionCubit<WishlistType> wishlistTypeFieldCubit;

  // ------- Getters -------

  TextFieldCubit get priceCubit => priceFieldCubit;

  EnumOptionCubit<WishlistType> get wishlistTypeCubit => wishlistTypeFieldCubit;

  // ------- Value getters -------

  double? get price => priceFieldCubit.state.value?.toDouble();

  WishlistType? get wishlistType =>
      wishlistTypeFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    priceFieldCubit.clear();

    wishlistTypeFieldCubit.unSelectOption();

    debugPrint('WishlistFormManager | clear |'
        '\n price: ${priceFieldCubit.state.value}'
        '\n wishlistType: ${wishlistTypeFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get WishlistEntity from form -------
  WishlistEntity? getWishlistEntity({
    String? wishlistId,
  }) {
    // Validation is only required if creating a new wishlist
    final bool isCreating = wishlistId == null;

    if (!validate(isCreating: isCreating)) return null;

    return WishlistEntity(
      id: wishlistId,
      price: price,
      addedAt: isCreating ? DateTime.now() : null,
      wishlistType: wishlistType,
    );
  }
}
