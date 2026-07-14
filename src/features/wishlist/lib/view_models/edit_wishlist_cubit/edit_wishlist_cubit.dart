import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:wishlist/applications/data/builders/i_builder/i_wishlist_data_builder.dart';
import 'package:wishlist/applications/data/models/wishlist_form_data.dart';
import 'package:wishlist/applications/managers/wishlist_data_manager.dart';
import 'package:wishlist/applications/managers/wishlist_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:wishlist/wishlist.dart';

part 'edit_wishlist_state.dart';

class EditWishlistCubit extends Cubit<EditWishlistState> {
  EditWishlistCubit({
    required this.wishlistFormManager,
    required this.wishlistDataManager,
    required this.wishlistDataBuilder,
  }) : super(const EditWishlistState());

  // ------- Field declarations -------
  final WishlistFormManager wishlistFormManager;
  final WishlistDataManager wishlistDataManager;
  final IWishlistDataBuilder wishlistDataBuilder;

  TextFieldCubit get priceFieldCubit => wishlistFormManager.priceCubit;

  TextFieldCubit get shopIdFieldCubit =>
      wishlistFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      wishlistFormManager.shopManager.nameCubit;

  TextFieldCubit get shopImgUrlFieldCubit =>
      wishlistFormManager.shopManager.imgUrlCubit;

  TextFieldCubit get productIdFieldCubit =>
      wishlistFormManager.productManager.idCubit;

  TextFieldCubit get productNameFieldCubit =>
      wishlistFormManager.productManager.nameCubit;

  TextFieldCubit get productImgUrlFieldCubit =>
      wishlistFormManager.productManager.imgUrlCubit;

  EnumOptionCubit<WishlistType> get wishlistTypeNameFieldCubit =>
      wishlistFormManager.wishlistTypeManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    wishlistFormManager.clear();
    emit(const EditWishlistState());
  }

  void initialize(WishlistEntity? wishlist) {
    final bool isUpdate = wishlist?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        wishlistId: wishlist?.id,
      ),
    );

    if (!isUpdate || wishlist == null) return;

    priceFieldCubit.onChanged(wishlist.price?.toFormattedString());

    shopIdFieldCubit.onChanged(wishlist.shop?.id);

    shopNameFieldCubit.onChanged(wishlist.shop?.name);

    shopImgUrlFieldCubit.onChanged(wishlist.shop?.imgUrl);

    productIdFieldCubit.onChanged(wishlist.product?.id);

    productNameFieldCubit.onChanged(wishlist.product?.name);

    productImgUrlFieldCubit.onChanged(wishlist.product?.imgUrl);
  }

  // -------- Submit Wishlist Edit Form -------------
  void submitWishlistForm({String? wishlistId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        wishlistFormManager.validate(isCreating: wishlistId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Wishlist Form validation failed')));
      return;
    }

    submit(wishlistId: wishlistId);
  }

  // ----- Save / Update the Wishlist Entity -------
  Future<void> submit({String? wishlistId}) async {
    final WishlistFormData? wishlistFormData =
        _buildWishlistFormData(wishlistId: wishlistId);

    if (wishlistFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Wishlist Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (wishlistId == null) {
        wishlistId = await wishlistDataManager.saveWishlistInfo(
            wishlistFormData: wishlistFormData);
      } else {
        await wishlistDataManager.updateWishlistInfo(
            wishlistFormData: wishlistFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  WishlistFormData? _buildWishlistFormData({String? wishlistId}) {
    final WishlistEntity? wishlistEntity =
        wishlistFormManager.getWishlistEntity(
      wishlistId: wishlistId ?? state.wishlistId,
    );

    return wishlistDataBuilder.buildFormData(
      wishlistEntity: wishlistEntity,
    );
  }
}
