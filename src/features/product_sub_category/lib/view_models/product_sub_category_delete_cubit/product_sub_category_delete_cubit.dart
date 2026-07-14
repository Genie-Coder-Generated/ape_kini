import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/product_sub_category.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_data_manager.dart';
import 'package:product_sub_category/applications/data/builders/i_builder/i_product_sub_category_data_builder.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:product_sub_category/applications/managers/product_sub_category_image_state_manager.dart';

part 'product_sub_category_delete_state.dart';

class ProductSubCategoryDeleteCubit
    extends Cubit<ProductSubCategoryDeleteState> {
  ProductSubCategoryDeleteCubit({
    required this.productSubCategoryFormManager,
    required this.productSubCategoryDataBuilder,
    required this.productSubCategoryDataManager,
    required this.productSubCategoryImageStateManager,
    required this.shopCategorySelectionCubit,
    required this.productCategorySelectionCubit,
  }) : super(const ProductSubCategoryDeleteState());

  final ProductSubCategoryFormManager productSubCategoryFormManager;
  final ProductSubCategoryDataManager productSubCategoryDataManager;
  final IProductSubCategoryDataBuilder productSubCategoryDataBuilder;

  final ProductSubCategoryImageStateManager productSubCategoryImageStateManager;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  final ProductCategorySelectionCubit productCategorySelectionCubit;

  ImageFieldCubit get imageFieldCubit =>
      productSubCategoryFormManager.imageCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteProductSubCategoryFromForm({
    required String productSubCategoryId,
  }) async {
    await deleteProductSubCategory(
      productSubCategoryId: productSubCategoryId,
      image: imageFieldCubit.state.imageUrl,
      imageCubit: imageFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteProductSubCategoryByEntity({
    required ProductSubCategoryEntity productSubCategoryEntity,
  }) async {
    await deleteProductSubCategory(
      productSubCategoryId: productSubCategoryEntity.id,
      image: productSubCategoryEntity.image,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteProductSubCategory({
    required String? productSubCategoryId,
    String? image,
    ImageFieldCubit? imageCubit,
  }) async {
    final ProductSubCategoryDeleteData? deleteData =
        _buildProductSubCategoryDeleteData(
      productSubCategoryId: productSubCategoryId,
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
        // 1. Erase ProductSubCategory document data
        productSubCategoryDataManager.deleteProductSubCategoryInfo(
          productSubCategoryDeleteData: deleteData,
        ),

        // 2. Clean up ProductSubCategory Images

        productSubCategoryImageStateManager.deleteImage(
          imgUrl: image,
          cubit: imageCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'ProductSubCategoryDeleteCubit | deleteProductSubCategory | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ProductSubCategoryDeleteData? _buildProductSubCategoryDeleteData({
    required String? productSubCategoryId,
  }) {
    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;
    final String? productCategoryId =
        productCategorySelectionCubit.selectedProductCategory?.id;

    return productSubCategoryDataBuilder.buildDeleteData(
      productSubCategoryId: productSubCategoryId,
      shopCategoryId: shopCategoryId,
      productCategoryId: productCategoryId,
    );
  }
}
