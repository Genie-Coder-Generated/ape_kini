import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/product_category.dart';
import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/managers/product_category_data_manager.dart';
import 'package:product_category/applications/data/builders/i_builder/i_product_category_data_builder.dart';
import 'package:product_category/applications/managers/product_category_form_manager.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:product_category/applications/managers/product_category_image_state_manager.dart';

part 'product_category_delete_state.dart';

class ProductCategoryDeleteCubit extends Cubit<ProductCategoryDeleteState> {
  ProductCategoryDeleteCubit({
    required this.productCategoryFormManager,
    required this.productCategoryDataBuilder,
    required this.productCategoryDataManager,
    required this.productCategoryImageStateManager,
    required this.shopCategorySelectionCubit,
  }) : super(const ProductCategoryDeleteState());

  final ProductCategoryFormManager productCategoryFormManager;
  final ProductCategoryDataManager productCategoryDataManager;
  final IProductCategoryDataBuilder productCategoryDataBuilder;

  final ProductCategoryImageStateManager productCategoryImageStateManager;

  final ShopCategorySelectionCubit shopCategorySelectionCubit;

  ImageFieldCubit get imageFieldCubit => productCategoryFormManager.imageCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteProductCategoryFromForm({
    required String productCategoryId,
  }) async {
    await deleteProductCategory(
      productCategoryId: productCategoryId,
      image: imageFieldCubit.state.imageUrl,
      imageCubit: imageFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteProductCategoryByEntity({
    required ProductCategoryEntity productCategoryEntity,
  }) async {
    await deleteProductCategory(
      productCategoryId: productCategoryEntity.id,
      image: productCategoryEntity.image,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteProductCategory({
    required String? productCategoryId,
    String? image,
    ImageFieldCubit? imageCubit,
  }) async {
    final ProductCategoryDeleteData? deleteData =
        _buildProductCategoryDeleteData(
      productCategoryId: productCategoryId,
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
        // 1. Erase ProductCategory document data
        productCategoryDataManager.deleteProductCategoryInfo(
          productCategoryDeleteData: deleteData,
        ),

        // 2. Clean up ProductCategory Images

        productCategoryImageStateManager.deleteImage(
          imgUrl: image,
          cubit: imageCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'ProductCategoryDeleteCubit | deleteProductCategory | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ProductCategoryDeleteData? _buildProductCategoryDeleteData({
    required String? productCategoryId,
  }) {
    final String? shopCategoryId =
        shopCategorySelectionCubit.selectedShopCategory?.id;

    return productCategoryDataBuilder.buildDeleteData(
      productCategoryId: productCategoryId,
      shopCategoryId: shopCategoryId,
    );
  }
}
