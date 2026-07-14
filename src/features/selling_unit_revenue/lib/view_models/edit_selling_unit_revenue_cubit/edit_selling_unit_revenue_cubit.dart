import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:selling_unit_revenue/applications/data/builders/i_builder/i_selling_unit_revenue_data_builder.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_data_manager.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:selling_unit_revenue/selling_unit_revenue.dart';

part 'edit_selling_unit_revenue_state.dart';

class EditSellingUnitRevenueCubit extends Cubit<EditSellingUnitRevenueState> {
  EditSellingUnitRevenueCubit({
    required this.sellingUnitRevenueFormManager,
    required this.sellingUnitRevenueDataManager,
    required this.sellingUnitRevenueDataBuilder,
    required this.shopSelectionCubit,
    required this.productSelectionCubit,
  }) : super(const EditSellingUnitRevenueState());

  // ------- Field declarations -------
  final SellingUnitRevenueFormManager sellingUnitRevenueFormManager;
  final SellingUnitRevenueDataManager sellingUnitRevenueDataManager;
  final ISellingUnitRevenueDataBuilder sellingUnitRevenueDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final ProductSelectionCubit productSelectionCubit;

  TextFieldCubit get quantitySoldFieldCubit =>
      sellingUnitRevenueFormManager.quantitySoldCubit;

  TextFieldCubit get revenueFieldCubit =>
      sellingUnitRevenueFormManager.revenueCubit;

  TextFieldCubit get profitFieldCubit =>
      sellingUnitRevenueFormManager.profitCubit;

  DateTimeCubit get dateFieldCubit => sellingUnitRevenueFormManager.dateCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    sellingUnitRevenueFormManager.clear();
    emit(const EditSellingUnitRevenueState());
  }

  void initialize(SellingUnitRevenueEntity? sellingUnitRevenue) {
    final bool isUpdate = sellingUnitRevenue?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? productId = productSelectionCubit.selectedProduct?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        sellingUnitRevenueId: sellingUnitRevenue?.id,
        shopId: shopId,
        productId: productId,
      ),
    );

    if (!isUpdate || sellingUnitRevenue == null) return;

    quantitySoldFieldCubit
        .onChanged(sellingUnitRevenue.quantitySold?.toFormattedString());

    revenueFieldCubit
        .onChanged(sellingUnitRevenue.revenue?.toFormattedString());

    profitFieldCubit.onChanged(sellingUnitRevenue.profit?.toFormattedString());
  }

  // -------- Submit SellingUnitRevenue Edit Form -------------
  void submitSellingUnitRevenueForm({String? sellingUnitRevenueId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        sellingUnitRevenueFormManager.validate(
            isCreating: sellingUnitRevenueId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'SellingUnitRevenue Form validation failed')));
      return;
    }

    submit(sellingUnitRevenueId: sellingUnitRevenueId);
  }

  // ----- Save / Update the SellingUnitRevenue Entity -------
  Future<void> submit({String? sellingUnitRevenueId}) async {
    final SellingUnitRevenueFormData? sellingUnitRevenueFormData =
        _buildSellingUnitRevenueFormData(
            sellingUnitRevenueId: sellingUnitRevenueId);

    if (sellingUnitRevenueFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid SellingUnitRevenue Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (sellingUnitRevenueId == null) {
        sellingUnitRevenueId =
            await sellingUnitRevenueDataManager.saveSellingUnitRevenueInfo(
                sellingUnitRevenueFormData: sellingUnitRevenueFormData);
      } else {
        await sellingUnitRevenueDataManager.updateSellingUnitRevenueInfo(
            sellingUnitRevenueFormData: sellingUnitRevenueFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  SellingUnitRevenueFormData? _buildSellingUnitRevenueFormData(
      {String? sellingUnitRevenueId}) {
    final SellingUnitRevenueEntity? sellingUnitRevenueEntity =
        sellingUnitRevenueFormManager.getSellingUnitRevenueEntity(
      sellingUnitRevenueId: sellingUnitRevenueId ?? state.sellingUnitRevenueId,
    );

    return sellingUnitRevenueDataBuilder.buildFormData(
      sellingUnitRevenueEntity: sellingUnitRevenueEntity,
      shopId: state.shopId,
      productId: state.productId,
    );
  }
}
