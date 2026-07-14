import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:cash/applications/data/builders/i_builder/i_cash_data_builder.dart';
import 'package:cash/applications/data/models/cash_form_data.dart';
import 'package:cash/applications/managers/cash_data_manager.dart';
import 'package:cash/applications/managers/cash_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:cash/cash.dart';

part 'edit_cash_state.dart';

class EditCashCubit extends Cubit<EditCashState> {
  EditCashCubit({
    required this.cashFormManager,
    required this.cashDataManager,
    required this.cashDataBuilder,
    required this.shopSelectionCubit,
    required this.branchSelectionCubit,
  }) : super(const EditCashState());

  // ------- Field declarations -------
  final CashFormManager cashFormManager;
  final CashDataManager cashDataManager;
  final ICashDataBuilder cashDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  final BranchSelectionCubit branchSelectionCubit;

  TextFieldCubit get notesFieldCubit => cashFormManager.notesCubit;

  TextFieldCubit get closingBalanceFieldCubit =>
      cashFormManager.closingBalanceCubit;

  DateTimeCubit get dateFieldCubit => cashFormManager.dateCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    cashFormManager.clear();
    emit(const EditCashState());
  }

  void initialize(CashEntity? cash) {
    final bool isUpdate = cash?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;
    final String? branchId = branchSelectionCubit.selectedBranch?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        cashId: cash?.id,
        shopId: shopId,
        branchId: branchId,
      ),
    );

    if (!isUpdate || cash == null) return;

    notesFieldCubit.onChanged(cash.notes);

    closingBalanceFieldCubit
        .onChanged(cash.closingBalance?.toFormattedString());
  }

  // -------- Submit Cash Edit Form -------------
  void submitCashForm({String? cashId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        cashFormManager.validate(isCreating: cashId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Cash Form validation failed')));
      return;
    }

    submit(cashId: cashId);
  }

  // ----- Save / Update the Cash Entity -------
  Future<void> submit({String? cashId}) async {
    final CashFormData? cashFormData = _buildCashFormData(cashId: cashId);

    if (cashFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Cash Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (cashId == null) {
        cashId = await cashDataManager.saveCashInfo(cashFormData: cashFormData);
      } else {
        await cashDataManager.updateCashInfo(cashFormData: cashFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  CashFormData? _buildCashFormData({String? cashId}) {
    final CashEntity? cashEntity = cashFormManager.getCashEntity(
      cashId: cashId ?? state.cashId,
    );

    return cashDataBuilder.buildFormData(
      cashEntity: cashEntity,
      shopId: state.shopId,
      branchId: state.branchId,
    );
  }
}
