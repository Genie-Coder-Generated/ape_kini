import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:product_revenue/applications/data/builders/i_builder/i_product_revenue_data_builder.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/applications/managers/product_revenue_data_manager.dart';
import 'package:product_revenue/applications/managers/product_revenue_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:product_revenue/product_revenue.dart';

part 'edit_product_revenue_state.dart';

class EditProductRevenueCubit extends Cubit<EditProductRevenueState> {
  EditProductRevenueCubit({
    required this.productRevenueFormManager,
    required this.productRevenueDataManager,
    required this.productRevenueDataBuilder,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const EditProductRevenueState());

  // ------- Field declarations -------
  final ProductRevenueFormManager productRevenueFormManager;
  final ProductRevenueDataManager productRevenueDataManager;
  final IProductRevenueDataBuilder productRevenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  TextFieldCubit get quantitySoldInBaseUnitFieldCubit =>
      productRevenueFormManager.quantitySoldInBaseUnitCubit;

  TextFieldCubit get totalTransactionsFieldCubit =>
      productRevenueFormManager.totalTransactionsCubit;

  TextFieldCubit get totalRefundsFieldCubit =>
      productRevenueFormManager.totalRefundsCubit;

  TextFieldCubit get totalRevenueFieldCubit =>
      productRevenueFormManager.totalRevenueCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      productRevenueFormManager.totalDiscountCubit;

  TextFieldCubit get totalPaidFieldCubit =>
      productRevenueFormManager.totalPaidCubit;

  TextFieldCubit get totalCostFieldCubit =>
      productRevenueFormManager.totalCostCubit;

  TextFieldCubit get totalProfitFieldCubit =>
      productRevenueFormManager.totalProfitCubit;

  TextFieldCubit get totalVatFieldCubit =>
      productRevenueFormManager.totalVatCubit;

  TextFieldCubit get refundAmountFieldCubit =>
      productRevenueFormManager.refundAmountCubit;

  TextFieldCubit get refundDiscountFieldCubit =>
      productRevenueFormManager.refundDiscountCubit;

  TextFieldCubit get refundVatFieldCubit =>
      productRevenueFormManager.refundVatCubit;

  TextFieldCubit get refundProfitLossFieldCubit =>
      productRevenueFormManager.refundProfitLossCubit;

  TextFieldCubit get finalRevenueFieldCubit =>
      productRevenueFormManager.finalRevenueCubit;

  TextFieldCubit get finalDiscountFieldCubit =>
      productRevenueFormManager.finalDiscountCubit;

  TextFieldCubit get finalVatFieldCubit =>
      productRevenueFormManager.finalVatCubit;

  TextFieldCubit get finalCostFieldCubit =>
      productRevenueFormManager.finalCostCubit;

  TextFieldCubit get finalProfitFieldCubit =>
      productRevenueFormManager.finalProfitCubit;

  DateTimeCubit get dateFieldCubit => productRevenueFormManager.dateCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    productRevenueFormManager.clear();
    emit(const EditProductRevenueState());
  }

  void initialize(ProductRevenueEntity? productRevenue) {
    final bool isUpdate = productRevenue?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        productRevenueId: productRevenue?.id,
        shopId: shopId,
        productId: productId,
      ),
    );

    if (!isUpdate || productRevenue == null) return;

    quantitySoldInBaseUnitFieldCubit
        .onChanged(productRevenue.quantitySoldInBaseUnit?.toFormattedString());

    totalTransactionsFieldCubit
        .onChanged(productRevenue.totalTransactions.toString());

    totalRefundsFieldCubit.onChanged(productRevenue.totalRefunds.toString());

    totalRevenueFieldCubit
        .onChanged(productRevenue.totalRevenue?.toFormattedString());

    totalDiscountFieldCubit
        .onChanged(productRevenue.totalDiscount?.toFormattedString());

    totalPaidFieldCubit
        .onChanged(productRevenue.totalPaid?.toFormattedString());

    totalCostFieldCubit
        .onChanged(productRevenue.totalCost?.toFormattedString());

    totalProfitFieldCubit
        .onChanged(productRevenue.totalProfit?.toFormattedString());

    totalVatFieldCubit.onChanged(productRevenue.totalVat?.toFormattedString());

    refundAmountFieldCubit
        .onChanged(productRevenue.refundAmount?.toFormattedString());

    refundDiscountFieldCubit
        .onChanged(productRevenue.refundDiscount?.toFormattedString());

    refundVatFieldCubit
        .onChanged(productRevenue.refundVat?.toFormattedString());

    refundProfitLossFieldCubit
        .onChanged(productRevenue.refundProfitLoss?.toFormattedString());

    finalRevenueFieldCubit
        .onChanged(productRevenue.finalRevenue?.toFormattedString());

    finalDiscountFieldCubit
        .onChanged(productRevenue.finalDiscount?.toFormattedString());

    finalVatFieldCubit.onChanged(productRevenue.finalVat?.toFormattedString());

    finalCostFieldCubit
        .onChanged(productRevenue.finalCost?.toFormattedString());

    finalProfitFieldCubit
        .onChanged(productRevenue.finalProfit?.toFormattedString());
  }

  // -------- Submit ProductRevenue Edit Form -------------
  void submitProductRevenueForm({String? productRevenueId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        productRevenueFormManager.validate(
            isCreating: productRevenueId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('ProductRevenue Form validation failed')));
      return;
    }

    submit(productRevenueId: productRevenueId);
  }

  // ----- Save / Update the ProductRevenue Entity -------
  Future<void> submit({String? productRevenueId}) async {
    final ProductRevenueFormData? productRevenueFormData =
        _buildProductRevenueFormData(productRevenueId: productRevenueId);

    if (productRevenueFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid ProductRevenue Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (productRevenueId == null) {
        productRevenueId =
            await productRevenueDataManager.saveProductRevenueInfo(
                productRevenueFormData: productRevenueFormData);
      } else {
        await productRevenueDataManager.updateProductRevenueInfo(
            productRevenueFormData: productRevenueFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ProductRevenueFormData? _buildProductRevenueFormData(
      {String? productRevenueId}) {
    final ProductRevenueEntity? productRevenueEntity =
        productRevenueFormManager.getProductRevenueEntity(
      productRevenueId: productRevenueId ?? state.productRevenueId,
    );

    return productRevenueDataBuilder.buildFormData(
      productRevenueEntity: productRevenueEntity,
      shopId: state.shopId,
      productId: state.productId,
    );
  }
}
