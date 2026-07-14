import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:favourite_shop/applications/data/builders/i_builder/i_favourite_shop_data_builder.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_form_data.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_data_manager.dart';
import 'package:favourite_shop/applications/managers/favourite_shop_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:favourite_shop/applications/managers/favourite_shop_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:favourite_shop/favourite_shop.dart';

import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:shop_category/extensions/shop_category_selection_extension.dart';

part 'edit_favourite_shop_state.dart';

class EditFavouriteShopCubit extends Cubit<EditFavouriteShopState> {
  EditFavouriteShopCubit({
    required this.favouriteShopFormManager,
    required this.favouriteShopDataManager,
    required this.favouriteShopDataBuilder,
    required this.favouriteShopImageStateManager,
    required this.shopCategorySelectionCubit,
  }) : super(const EditFavouriteShopState());

  // ------- Field declarations -------
  final FavouriteShopFormManager favouriteShopFormManager;
  final FavouriteShopDataManager favouriteShopDataManager;
  final IFavouriteShopDataBuilder favouriteShopDataBuilder;

  final FavouriteShopImageStateManager favouriteShopImageStateManager;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  TextFieldCubit get totalDueFieldCubit =>
      favouriteShopFormManager.totalDueCubit;

  ImageFieldCubit get imgUrlFieldCubit => favouriteShopFormManager.imgUrlCubit;

  TextFieldCubit get shopNameFieldCubit =>
      favouriteShopFormManager.shopNameCubit;

  TextFieldCubit get ratingFieldCubit => favouriteShopFormManager.ratingCubit;

  SwitchCubit get isOpenSwitchCubit => favouriteShopFormManager.isOpenCubit;

  TextFieldCubit get shopCategoryNameFieldCubit =>
      favouriteShopFormManager.shopCategoryManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    favouriteShopFormManager.clear();
    emit(const EditFavouriteShopState());
  }

  void initialize(FavouriteShopEntity? favouriteShop) {
    final bool isUpdate = favouriteShop?.shopId != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        favouriteShopId: favouriteShop?.shopId,
      ),
    );

    if (!isUpdate || favouriteShop == null) return;

    totalDueFieldCubit.onChanged(favouriteShop.totalDue?.toFormattedString());

    shopNameFieldCubit.onChanged(favouriteShop.shopName);

    ratingFieldCubit.onChanged(favouriteShop.rating?.toFormattedString());

    isOpenSwitchCubit.toggle(value: favouriteShop.isOpen);

    shopCategoryNameFieldCubit.onChanged(favouriteShop.shopCategory?.name);
  }

  // -------- Submit FavouriteShop Edit Form -------------
  void submitFavouriteShopForm({String? favouriteShopId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        favouriteShopFormManager.validate(isCreating: favouriteShopId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('FavouriteShop Form validation failed')));
      return;
    }

    submit(favouriteShopId: favouriteShopId);
  }

  // ----- Save / Update the FavouriteShop Entity -------
  Future<void> submit({String? favouriteShopId}) async {
    final FavouriteShopFormData? favouriteShopFormData =
        _buildFavouriteShopFormData(favouriteShopId: favouriteShopId);

    if (favouriteShopFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid FavouriteShop Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (favouriteShopId == null) {
        favouriteShopId = await favouriteShopDataManager.saveFavouriteShopInfo(
            favouriteShopFormData: favouriteShopFormData);
      } else {
        await favouriteShopDataManager.updateFavouriteShopInfo(
            favouriteShopFormData: favouriteShopFormData);
      }

      await favouriteShopImageStateManager.uploadImage(
        favouriteShopId: favouriteShopId,
        pickedFile: favouriteShopFormManager.imgUrlPickedFile,
        cubit: imgUrlFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  FavouriteShopFormData? _buildFavouriteShopFormData(
      {String? favouriteShopId}) {
    final FavouriteShopEntity? favouriteShopEntity =
        favouriteShopFormManager.getFavouriteShopEntity(
      favouriteShopId: favouriteShopId ?? state.favouriteShopId,
      shopCategory: shopCategorySelectionCubit.selectedShopCategory,
    );

    return favouriteShopDataBuilder.buildFormData(
      favouriteShopEntity: favouriteShopEntity,
    );
  }
}
