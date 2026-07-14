import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:withdrawal_request/applications/data/builders/i_builder/i_withdrawal_request_data_builder.dart';
import 'package:withdrawal_request/applications/data/models/withdrawal_request_form_data.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_data_manager.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:withdrawal_request/withdrawal_request.dart';

part 'edit_withdrawal_request_state.dart';

class EditWithdrawalRequestCubit extends Cubit<EditWithdrawalRequestState> {
  EditWithdrawalRequestCubit({
    required this.withdrawalRequestFormManager,
    required this.withdrawalRequestDataManager,
    required this.withdrawalRequestDataBuilder,
  }) : super(const EditWithdrawalRequestState());

  // ------- Field declarations -------
  final WithdrawalRequestFormManager withdrawalRequestFormManager;
  final WithdrawalRequestDataManager withdrawalRequestDataManager;
  final IWithdrawalRequestDataBuilder withdrawalRequestDataBuilder;

  TextFieldCubit get accountNumberFieldCubit =>
      withdrawalRequestFormManager.accountNumberCubit;

  TextFieldCubit get amountFieldCubit =>
      withdrawalRequestFormManager.amountCubit;

  DateTimeCubit get processedAtFieldCubit =>
      withdrawalRequestFormManager.processedAtCubit;

  TextFieldCubit get shopIdFieldCubit =>
      withdrawalRequestFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      withdrawalRequestFormManager.shopManager.nameCubit;

  TextFieldCubit get shopImgUrlFieldCubit =>
      withdrawalRequestFormManager.shopManager.imgUrlCubit;

  TextFieldCubit get processedByIdFieldCubit =>
      withdrawalRequestFormManager.processedByManager.idCubit;

  TextFieldCubit get processedByNameFieldCubit =>
      withdrawalRequestFormManager.processedByManager.nameCubit;

  EnumOptionCubit<WithdrawalMethod> get paymentMethodNameFieldCubit =>
      withdrawalRequestFormManager.paymentMethodManager.nameCubit;

  EnumOptionCubit<WithdrawalStatus> get statusNameFieldCubit =>
      withdrawalRequestFormManager.statusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    withdrawalRequestFormManager.clear();
    emit(const EditWithdrawalRequestState());
  }

  void initialize(WithdrawalRequestEntity? withdrawalRequest) {
    final bool isUpdate = withdrawalRequest?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        withdrawalRequestId: withdrawalRequest?.id,
      ),
    );

    if (!isUpdate || withdrawalRequest == null) return;

    accountNumberFieldCubit.onChanged(withdrawalRequest.accountNumber);

    amountFieldCubit.onChanged(withdrawalRequest.amount?.toFormattedString());

    shopIdFieldCubit.onChanged(withdrawalRequest.shop?.id);

    shopNameFieldCubit.onChanged(withdrawalRequest.shop?.name);

    shopImgUrlFieldCubit.onChanged(withdrawalRequest.shop?.imgUrl);

    processedByIdFieldCubit.onChanged(withdrawalRequest.processedBy?.id);

    processedByNameFieldCubit.onChanged(withdrawalRequest.processedBy?.name);
  }

  // -------- Submit WithdrawalRequest Edit Form -------------
  void submitWithdrawalRequestForm({String? withdrawalRequestId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        withdrawalRequestFormManager.validate(
            isCreating: withdrawalRequestId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed(
              'WithdrawalRequest Form validation failed')));
      return;
    }

    submit(withdrawalRequestId: withdrawalRequestId);
  }

  // ----- Save / Update the WithdrawalRequest Entity -------
  Future<void> submit({String? withdrawalRequestId}) async {
    final WithdrawalRequestFormData? withdrawalRequestFormData =
        _buildWithdrawalRequestFormData(
            withdrawalRequestId: withdrawalRequestId);

    if (withdrawalRequestFormData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Invalid WithdrawalRequest Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (withdrawalRequestId == null) {
        withdrawalRequestId =
            await withdrawalRequestDataManager.saveWithdrawalRequestInfo(
                withdrawalRequestFormData: withdrawalRequestFormData);
      } else {
        await withdrawalRequestDataManager.updateWithdrawalRequestInfo(
            withdrawalRequestFormData: withdrawalRequestFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  WithdrawalRequestFormData? _buildWithdrawalRequestFormData(
      {String? withdrawalRequestId}) {
    final WithdrawalRequestEntity? withdrawalRequestEntity =
        withdrawalRequestFormManager.getWithdrawalRequestEntity(
      withdrawalRequestId: withdrawalRequestId ?? state.withdrawalRequestId,
    );

    return withdrawalRequestDataBuilder.buildFormData(
      withdrawalRequestEntity: withdrawalRequestEntity,
    );
  }
}
