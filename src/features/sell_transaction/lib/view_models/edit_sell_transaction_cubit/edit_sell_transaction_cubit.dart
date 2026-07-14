import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:sell_transaction/applications/data/builders/i_builder/i_sell_transaction_data_builder.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_data_manager.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:sell_transaction/sell_transaction.dart';

part 'edit_sell_transaction_state.dart';

class EditSellTransactionCubit extends Cubit<EditSellTransactionState> {
  EditSellTransactionCubit({
    required this.sellTransactionFormManager,
    required this.sellTransactionDataManager,
    required this.sellTransactionDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditSellTransactionState());

  // ------- Field declarations -------
  final SellTransactionFormManager sellTransactionFormManager;
  final SellTransactionDataManager sellTransactionDataManager;
  final ISellTransactionDataBuilder sellTransactionDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  TextFieldCubit get quantityInSellingUnitFieldCubit =>
      sellTransactionFormManager.quantityInSellingUnitCubit;

  TextFieldCubit get quantitySoldInBaseUnitFieldCubit =>
      sellTransactionFormManager.quantitySoldInBaseUnitCubit;

  TextFieldCubit get totalDiscountFieldCubit =>
      sellTransactionFormManager.totalDiscountCubit;

  TextFieldCubit get offerFreeQuantityFieldCubit =>
      sellTransactionFormManager.offerFreeQuantityCubit;

  TextFieldCubit get vatAmountFieldCubit =>
      sellTransactionFormManager.vatAmountCubit;

  TextFieldCubit get grossRevenueFieldCubit =>
      sellTransactionFormManager.grossRevenueCubit;

  TextFieldCubit get totalPaidFieldCubit =>
      sellTransactionFormManager.totalPaidCubit;

  TextFieldCubit get totalCostFieldCubit =>
      sellTransactionFormManager.totalCostCubit;

  TextFieldCubit get profitFieldCubit => sellTransactionFormManager.profitCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    sellTransactionFormManager.clear();
    emit(const EditSellTransactionState());
  }

  void initialize(SellTransactionEntity? sellTransaction) {
    final bool isUpdate = sellTransaction?.transactionId != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        sellTransactionId: sellTransaction?.transactionId,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || sellTransaction == null) return;

    quantityInSellingUnitFieldCubit
        .onChanged(sellTransaction.quantityInSellingUnit?.toFormattedString());

    quantitySoldInBaseUnitFieldCubit
        .onChanged(sellTransaction.quantitySoldInBaseUnit?.toFormattedString());

    totalDiscountFieldCubit
        .onChanged(sellTransaction.totalDiscount?.toFormattedString());

    offerFreeQuantityFieldCubit
        .onChanged(sellTransaction.offerFreeQuantity.toString());

    vatAmountFieldCubit
        .onChanged(sellTransaction.vatAmount?.toFormattedString());

    grossRevenueFieldCubit
        .onChanged(sellTransaction.grossRevenue?.toFormattedString());

    totalPaidFieldCubit
        .onChanged(sellTransaction.totalPaid?.toFormattedString());

    totalCostFieldCubit
        .onChanged(sellTransaction.totalCost?.toFormattedString());

    profitFieldCubit.onChanged(sellTransaction.profit?.toFormattedString());
  }

  // -------- Submit SellTransaction Edit Form -------------
  void submitSellTransactionForm({String? sellTransactionId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        sellTransactionFormManager.validate(
            isCreating: sellTransactionId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'SellTransaction Form validation failed')));
      return;
    }

    submit(sellTransactionId: sellTransactionId);
  }

  // ----- Save / Update the SellTransaction Entity -------
  Future<void> submit({String? sellTransactionId}) async {
    final SellTransactionFormData? sellTransactionFormData =
        _buildSellTransactionFormData(sellTransactionId: sellTransactionId);

    if (sellTransactionFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid SellTransaction Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (sellTransactionId == null) {
        sellTransactionId =
            await sellTransactionDataManager.saveSellTransactionInfo(
                sellTransactionFormData: sellTransactionFormData);
      } else {
        await sellTransactionDataManager.updateSellTransactionInfo(
            sellTransactionFormData: sellTransactionFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SellTransactionFormData? _buildSellTransactionFormData(
      {String? sellTransactionId}) {
    final SellTransactionEntity? sellTransactionEntity =
        sellTransactionFormManager.getSellTransactionEntity(
      sellTransactionId: sellTransactionId ?? state.sellTransactionId,
    );

    return sellTransactionDataBuilder.buildFormData(
      sellTransactionEntity: sellTransactionEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
