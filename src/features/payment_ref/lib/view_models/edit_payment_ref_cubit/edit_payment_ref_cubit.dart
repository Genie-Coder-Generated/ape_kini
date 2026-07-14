import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:payment_ref/applications/data/builders/i_builder/i_payment_ref_data_builder.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/applications/managers/payment_ref_data_manager.dart';
import 'package:payment_ref/applications/managers/payment_ref_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:payment_ref/payment_ref.dart';

part 'edit_payment_ref_state.dart';

class EditPaymentRefCubit extends Cubit<EditPaymentRefState> {
  EditPaymentRefCubit({
    required this.paymentRefFormManager,
    required this.paymentRefDataManager,
    required this.paymentRefDataBuilder,
    required this.shopSelectionCubit,
  }) : super(const EditPaymentRefState());

  // ------- Field declarations -------
  final PaymentRefFormManager paymentRefFormManager;
  final PaymentRefDataManager paymentRefDataManager;
  final IPaymentRefDataBuilder paymentRefDataBuilder;

  final ShopSelectionCubit shopSelectionCubit;

  TextFieldCubit get paymentIdFieldCubit =>
      paymentRefFormManager.paymentIdCubit;

  TextFieldCubit get referenceIdFieldCubit =>
      paymentRefFormManager.referenceIdCubit;

  TextFieldCubit get referenceLabelFieldCubit =>
      paymentRefFormManager.referenceLabelCubit;

  TextFieldCubit get amountFieldCubit => paymentRefFormManager.amountCubit;

  EnumOptionCubit<PaymentPurpose> get purposeNameFieldCubit =>
      paymentRefFormManager.purposeManager.nameCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusNameFieldCubit =>
      paymentRefFormManager.paymentStatusManager.nameCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    paymentRefFormManager.clear();
    emit(const EditPaymentRefState());
  }

  void initialize(PaymentRefEntity? paymentRef) {
    final bool isUpdate = paymentRef?.id != null;
    final String? shopId = shopSelectionCubit.selectedShop?.id;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        paymentRefId: paymentRef?.id,
        shopId: shopId,
      ),
    );

    if (!isUpdate || paymentRef == null) return;

    paymentIdFieldCubit.onChanged(paymentRef.paymentId);

    referenceIdFieldCubit.onChanged(paymentRef.referenceId);

    referenceLabelFieldCubit.onChanged(paymentRef.referenceLabel);

    amountFieldCubit.onChanged(paymentRef.amount?.toFormattedString());
  }

  // -------- Submit PaymentRef Edit Form -------------
  void submitPaymentRefForm({String? paymentRefId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        paymentRefFormManager.validate(isCreating: paymentRefId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('PaymentRef Form validation failed')));
      return;
    }

    submit(paymentRefId: paymentRefId);
  }

  // ----- Save / Update the PaymentRef Entity -------
  Future<void> submit({String? paymentRefId}) async {
    final PaymentRefFormData? paymentRefFormData =
        _buildPaymentRefFormData(paymentRefId: paymentRefId);

    if (paymentRefFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid PaymentRef Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (paymentRefId == null) {
        paymentRefId = await paymentRefDataManager.savePaymentRefInfo(
            paymentRefFormData: paymentRefFormData);
      } else {
        await paymentRefDataManager.updatePaymentRefInfo(
            paymentRefFormData: paymentRefFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  PaymentRefFormData? _buildPaymentRefFormData({String? paymentRefId}) {
    final PaymentRefEntity? paymentRefEntity =
        paymentRefFormManager.getPaymentRefEntity(
      paymentRefId: paymentRefId ?? state.paymentRefId,
    );

    return paymentRefDataBuilder.buildFormData(
      paymentRefEntity: paymentRefEntity,
      shopId: state.shopId,
    );
  }
}
