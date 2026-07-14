import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/product.dart';
import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/managers/product_data_manager.dart';
import 'package:product/applications/data/builders/i_builder/i_product_data_builder.dart';
import 'package:product/applications/managers/product_form_manager.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:product/applications/managers/product_image_state_manager.dart';

part 'product_delete_state.dart';

class ProductDeleteCubit extends Cubit<ProductDeleteState> {
  ProductDeleteCubit({
    required this.productFormManager,
    required this.productDataBuilder,
    required this.productDataManager,
    required this.productImageStateManager,
    required this.shopSelectionCubit,
  }) : super(const ProductDeleteState());

  final ProductFormManager productFormManager;
  final ProductDataManager productDataManager;
  final IProductDataBuilder productDataBuilder;

  final ProductImageStateManager productImageStateManager;

  final ShopSelectionCubit shopSelectionCubit;

  ImageFieldCubit get imgUrlFieldCubit => productFormManager.imgUrlCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteProductFromForm({
    required String productId,
  }) async {
    await deleteProduct(
      productId: productId,
      imgUrl: imgUrlFieldCubit.state.imageUrl,
      imgUrlCubit: imgUrlFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteProductByEntity({
    required ProductEntity productEntity,
  }) async {
    await deleteProduct(
      productId: productEntity.id,
      imgUrl: productEntity.imgUrl,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteProduct({
    required String? productId,
    String? imgUrl,
    ImageFieldCubit? imgUrlCubit,
  }) async {
    final ProductDeleteData? deleteData = _buildProductDeleteData(
      productId: productId,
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
        // 1. Erase Product document data
        productDataManager.deleteProductInfo(
          productDeleteData: deleteData,
        ),

        // 2. Clean up Product Images

        productImageStateManager.deleteImage(
          imgUrl: imgUrl,
          cubit: imgUrlCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('ProductDeleteCubit | deleteProduct | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ProductDeleteData? _buildProductDeleteData({
    required String? productId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    return productDataBuilder.buildDeleteData(
      productId: productId,
      shopId: shopId,
    );
  }
}
