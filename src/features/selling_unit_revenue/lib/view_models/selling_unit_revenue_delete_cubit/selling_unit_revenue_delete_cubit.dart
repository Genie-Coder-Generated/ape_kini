import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/selling_unit_revenue.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_data_manager.dart';
import 'package:selling_unit_revenue/applications/data/builders/i_builder/i_selling_unit_revenue_data_builder.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_form_manager.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'selling_unit_revenue_delete_state.dart';

class SellingUnitRevenueDeleteCubit
    extends Cubit<SellingUnitRevenueDeleteState> {
  SellingUnitRevenueDeleteCubit({
    required this.sellingUnitRevenueFormManager,
    required this.sellingUnitRevenueDataBuilder,
    required this.sellingUnitRevenueDataManager,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const SellingUnitRevenueDeleteState());

  final SellingUnitRevenueFormManager sellingUnitRevenueFormManager;
  final SellingUnitRevenueDataManager sellingUnitRevenueDataManager;
  final ISellingUnitRevenueDataBuilder sellingUnitRevenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteSellingUnitRevenueFromForm({
    required String sellingUnitRevenueId,
  }) async {
    await deleteSellingUnitRevenue(
      sellingUnitRevenueId: sellingUnitRevenueId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteSellingUnitRevenueByEntity({
    required SellingUnitRevenueEntity sellingUnitRevenueEntity,
  }) async {
    await deleteSellingUnitRevenue(
      sellingUnitRevenueId: sellingUnitRevenueEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteSellingUnitRevenue({
    required String? sellingUnitRevenueId,
  }) async {
    final SellingUnitRevenueDeleteData? deleteData =
        _buildSellingUnitRevenueDeleteData(
      sellingUnitRevenueId: sellingUnitRevenueId,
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
        // 1. Erase SellingUnitRevenue document data
        sellingUnitRevenueDataManager.deleteSellingUnitRevenueInfo(
          sellingUnitRevenueDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueDeleteCubit | deleteSellingUnitRevenue | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  SellingUnitRevenueDeleteData? _buildSellingUnitRevenueDeleteData({
    required String? sellingUnitRevenueId,
  }) {
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    return sellingUnitRevenueDataBuilder.buildDeleteData(
      sellingUnitRevenueId: sellingUnitRevenueId,
      shopId: shopId,
      productId: productId,
    );
  }
}
