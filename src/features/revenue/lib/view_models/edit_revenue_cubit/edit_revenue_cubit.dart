import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:revenue/applications/data/builders/i_builder/i_revenue_data_builder.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/applications/managers/revenue_data_manager.dart';
import 'package:revenue/applications/managers/revenue_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:revenue/revenue.dart';

part 'edit_revenue_state.dart';

class EditRevenueCubit extends Cubit<EditRevenueState> {
  EditRevenueCubit({
    required this.revenueFormManager,
    required this.revenueDataManager,
    required this.revenueDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditRevenueState());

  // ------- Field declarations -------
  final RevenueFormManager revenueFormManager;
  final RevenueDataManager revenueDataManager;
  final IRevenueDataBuilder revenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  TextFieldCubit get totalOrdersFieldCubit =>
      revenueFormManager.totalOrdersCubit;

  TextFieldCubit get totalSalesCountFieldCubit =>
      revenueFormManager.totalSalesCountCubit;

  TextFieldCubit get totalRefundsFieldCubit =>
      revenueFormManager.totalRefundsCubit;

  TextFieldCubit get grossRevenueFieldCubit =>
      revenueFormManager.grossRevenueCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      revenueFormManager.totalDiscountCubit;

  TextFieldCubit get vatCollectedFieldCubit =>
      revenueFormManager.vatCollectedCubit;

  TextFieldCubit get totalPaidFieldCubit => revenueFormManager.totalPaidCubit;

  TextFieldCubit get netRevenueFieldCubit => revenueFormManager.netRevenueCubit;

  TextFieldCubit get totalCostFieldCubit => revenueFormManager.totalCostCubit;

  TextFieldCubit get grossProfitFieldCubit =>
      revenueFormManager.grossProfitCubit;

  TextFieldCubit get refundAmountFieldCubit =>
      revenueFormManager.refundAmountCubit;

  TextFieldCubit get refundDiscountFieldCubit =>
      revenueFormManager.refundDiscountCubit;

  TextFieldCubit get refundVatFieldCubit => revenueFormManager.refundVatCubit;

  TextFieldCubit get refundProfitLossFieldCubit =>
      revenueFormManager.refundProfitLossCubit;

  TextFieldCubit get finalRevenueFieldCubit =>
      revenueFormManager.finalRevenueCubit;

  TextFieldCubit get finalDiscountFieldCubit =>
      revenueFormManager.finalDiscountCubit;

  TextFieldCubit get finalVatFieldCubit => revenueFormManager.finalVatCubit;

  TextFieldCubit get finalCostFieldCubit => revenueFormManager.finalCostCubit;

  TextFieldCubit get netProfitFieldCubit => revenueFormManager.netProfitCubit;

  DateTimeCubit get dateFieldCubit => revenueFormManager.dateCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    revenueFormManager.clear();
    emit(const EditRevenueState());
  }

  void initialize(RevenueEntity? revenue) {
    final bool isUpdate = revenue?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        revenueId: revenue?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || revenue == null) return;

    totalOrdersFieldCubit.onChanged(revenue.totalOrders.toString());

    totalSalesCountFieldCubit.onChanged(revenue.totalSalesCount.toString());

    totalRefundsFieldCubit.onChanged(revenue.totalRefunds.toString());

    grossRevenueFieldCubit.onChanged(revenue.grossRevenue?.toFormattedString());

    totalDiscountFieldCubit
        .onChanged(revenue.totalDiscount?.toFormattedString());

    vatCollectedFieldCubit.onChanged(revenue.vatCollected?.toFormattedString());

    totalPaidFieldCubit.onChanged(revenue.totalPaid?.toFormattedString());

    netRevenueFieldCubit.onChanged(revenue.netRevenue?.toFormattedString());

    totalCostFieldCubit.onChanged(revenue.totalCost?.toFormattedString());

    grossProfitFieldCubit.onChanged(revenue.grossProfit?.toFormattedString());

    refundAmountFieldCubit.onChanged(revenue.refundAmount?.toFormattedString());

    refundDiscountFieldCubit
        .onChanged(revenue.refundDiscount?.toFormattedString());

    refundVatFieldCubit.onChanged(revenue.refundVat?.toFormattedString());

    refundProfitLossFieldCubit
        .onChanged(revenue.refundProfitLoss?.toFormattedString());

    finalRevenueFieldCubit.onChanged(revenue.finalRevenue?.toFormattedString());

    finalDiscountFieldCubit
        .onChanged(revenue.finalDiscount?.toFormattedString());

    finalVatFieldCubit.onChanged(revenue.finalVat?.toFormattedString());

    finalCostFieldCubit.onChanged(revenue.finalCost?.toFormattedString());

    netProfitFieldCubit.onChanged(revenue.netProfit?.toFormattedString());
  }

  // -------- Submit Revenue Edit Form -------------
  void submitRevenueForm({String? revenueId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        revenueFormManager.validate(isCreating: revenueId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Revenue Form validation failed')));
      return;
    }

    submit(revenueId: revenueId);
  }

  // ----- Save / Update the Revenue Entity -------
  Future<void> submit({String? revenueId}) async {
    final RevenueFormData? revenueFormData =
        _buildRevenueFormData(revenueId: revenueId);

    if (revenueFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Revenue Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (revenueId == null) {
        revenueId = await revenueDataManager.saveRevenueInfo(
            revenueFormData: revenueFormData);
      } else {
        await revenueDataManager.updateRevenueInfo(
            revenueFormData: revenueFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  RevenueFormData? _buildRevenueFormData({String? revenueId}) {
    final RevenueEntity? revenueEntity = revenueFormManager.getRevenueEntity(
      revenueId: revenueId ?? state.revenueId,
    );

    return revenueDataBuilder.buildFormData(
      revenueEntity: revenueEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
