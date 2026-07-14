import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/product_revenue.dart';
import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/managers/product_revenue_data_manager.dart';
import 'package:product_revenue/applications/data/builders/i_builder/i_product_revenue_data_builder.dart';
import 'package:product_revenue/applications/managers/product_revenue_form_manager.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'product_revenue_delete_state.dart';

class ProductRevenueDeleteCubit extends Cubit<ProductRevenueDeleteState> {
  ProductRevenueDeleteCubit({
    required this.productRevenueFormManager,
    required this.productRevenueDataBuilder,
    required this.productRevenueDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const ProductRevenueDeleteState());

  final ProductRevenueFormManager productRevenueFormManager;
  final ProductRevenueDataManager productRevenueDataManager;
  final IProductRevenueDataBuilder productRevenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteProductRevenueFromForm({
    required String productRevenueId,
  }) async {
    await deleteProductRevenue(
      productRevenueId: productRevenueId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteProductRevenueByEntity({
    required ProductRevenueEntity productRevenueEntity,
  }) async {
    await deleteProductRevenue(
      productRevenueId: productRevenueEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteProductRevenue({
    required String? productRevenueId,
  }) async {
    final ProductRevenueDeleteData? deleteData = _buildProductRevenueDeleteData(
      productRevenueId: productRevenueId,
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
        // 1. Erase ProductRevenue document data
        productRevenueDataManager.deleteProductRevenueInfo(
          productRevenueDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'ProductRevenueDeleteCubit | deleteProductRevenue | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  ProductRevenueDeleteData? _buildProductRevenueDeleteData({
    required String? productRevenueId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    return productRevenueDataBuilder.buildDeleteData(
      productRevenueId: productRevenueId,
      shopId: shopId,
      productId: productId,
    );
  }
}
