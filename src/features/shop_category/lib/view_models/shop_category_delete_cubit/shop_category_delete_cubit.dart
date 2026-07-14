import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/shop_category.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/applications/managers/shop_category_data_manager.dart';
import 'package:shop_category/applications/data/builders/i_builder/i_shop_category_data_builder.dart';
import 'package:shop_category/applications/managers/shop_category_form_manager.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:shop_category/applications/managers/shop_category_image_state_manager.dart';

part 'shop_category_delete_state.dart';

class ShopCategoryDeleteCubit extends Cubit<ShopCategoryDeleteState> {
  ShopCategoryDeleteCubit({
    required this.shopCategoryFormManager,
    required this.shopCategoryDataBuilder,
    required this.shopCategoryDataManager,
    required this.shopCategoryImageStateManager,
  }) : super(const ShopCategoryDeleteState());

  final ShopCategoryFormManager shopCategoryFormManager;
  final ShopCategoryDataManager shopCategoryDataManager;
  final IShopCategoryDataBuilder shopCategoryDataBuilder;

  final ShopCategoryImageStateManager shopCategoryImageStateManager;

  ImageFieldCubit get imgUrlFieldCubit => shopCategoryFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteShopCategoryFromForm({
    required String shopCategoryId,
  }) async {
    await deleteShopCategory(
      shopCategoryId: shopCategoryId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteShopCategoryByEntity({
    required ShopCategoryEntity shopCategoryEntity,
  }) async {
    await deleteShopCategory(
      shopCategoryId: shopCategoryEntity.id,
      imgUrl: shopCategoryEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteShopCategory({
    required String? shopCategoryId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final ShopCategoryDeleteData? deleteData = _buildShopCategoryDeleteData(
      shopCategoryId: shopCategoryId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase ShopCategory document data
        shopCategoryDataManager.deleteShopCategoryInfo(
          shopCategoryDeleteData: deleteData,
        ),

        // 2. Clean up ShopCategory Images

        shopCategoryImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ShopCategoryDeleteCubit | deleteShopCategory | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ShopCategoryDeleteData? _buildShopCategoryDeleteData({
    required String? shopCategoryId,
  }) {
    return shopCategoryDataBuilder.buildDeleteData(
      shopCategoryId: shopCategoryId,
    );
  }
}
