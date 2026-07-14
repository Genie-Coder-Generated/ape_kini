import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:payment/applications/data/builders/i_builder/i_payment_data_builder.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/applications/managers/payment_data_manager.dart';
import 'package:payment/applications/managers/payment_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:payment/payment.dart';

part 'edit_payment_state.dart';

class EditPaymentCubit extends Cubit<EditPaymentState> {
  EditPaymentCubit({
    required this.paymentFormManager,
    required this.paymentDataManager,
    required this.paymentDataBuilder,
  }) : super(const EditPaymentState());

  // ------- Field declarations -------
  final PaymentFormManager paymentFormManager;
  final PaymentDataManager paymentDataManager;
  final IPaymentDataBuilder paymentDataBuilder;

  TextFieldCubit get amountFieldCubit => paymentFormManager.amountCubit;

  TextFieldCubit get shopIdFieldCubit => paymentFormManager.shopManager.idCubit;

  TextFieldCubit get shopNameFieldCubit =>
      paymentFormManager.shopManager.nameCubit;

  TextFieldCubit get shopImgUrlFieldCubit =>
      paymentFormManager.shopManager.imgUrlCubit;

  TextFieldCubit get paidByIdFieldCubit =>
      paymentFormManager.paidByManager.idCubit;

  TextFieldCubit get paidByNameFieldCubit =>
      paymentFormManager.paidByManager.nameCubit;

  TextFieldCubit get paidByPhoneFieldCubit =>
      paymentFormManager.paidByManager.phoneCubit;

  EnumOptionCubit<SellerType> get sellerTypeNameFieldCubit =>
      paymentFormManager.sellerTypeManager.nameCubit;

  EnumOptionCubit<PaymentPurpose> get purposeNameFieldCubit =>
      paymentFormManager.purposeManager.nameCubit;

  EnumOptionCubit<PaymentStatus> get paymentStatusNameFieldCubit =>
      paymentFormManager.paymentStatusManager.nameCubit;

  TextFieldCubit get referenceLabelFieldCubit =>
      paymentFormManager.referenceLabelCubit;

  TextFieldCubit get currencyFieldCubit => paymentFormManager.currencyCubit;

  TextFieldCubit get invoiceUrlFieldCubit => paymentFormManager.invoiceUrlCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    paymentFormManager.clear();
    emit(const EditPaymentState());
  }

  void initialize(PaymentEntity? payment) {
    final bool isUpdate = payment?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        paymentId: payment?.id,
      ),
    );

    if (!isUpdate || payment == null) return;

    amountFieldCubit.onChanged(payment.amount?.toFormattedString());

    shopIdFieldCubit.onChanged(payment.shop?.id);

    shopNameFieldCubit.onChanged(payment.shop?.name);

    shopImgUrlFieldCubit.onChanged(payment.shop?.imgUrl);

    paidByIdFieldCubit.onChanged(payment.paidBy?.id);

    paidByNameFieldCubit.onChanged(payment.paidBy?.name);

    paidByPhoneFieldCubit.onChanged(payment.paidBy?.phone);

    referenceLabelFieldCubit.onChanged(payment.referenceLabel);

    currencyFieldCubit.onChanged(payment.currency);

    invoiceUrlFieldCubit.onChanged(payment.invoiceUrl);
  }

  // -------- Submit Payment Edit Form -------------
  void submitPaymentForm({String? paymentId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        paymentFormManager.validate(isCreating: paymentId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Payment Form validation failed')));
      return;
    }

    submit(paymentId: paymentId);
  }

  // ----- Save / Update the Payment Entity -------
  Future<void> submit({String? paymentId}) async {
    final PaymentFormData? paymentFormData =
        _buildPaymentFormData(paymentId: paymentId);

    if (paymentFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Payment Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (paymentId == null) {
        paymentId = await paymentDataManager.savePaymentInfo(
            paymentFormData: paymentFormData);
      } else {
        await paymentDataManager.updatePaymentInfo(
            paymentFormData: paymentFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  PaymentFormData? _buildPaymentFormData({String? paymentId}) {
    final PaymentEntity? paymentEntity = paymentFormManager.getPaymentEntity(
      paymentId: paymentId ?? state.paymentId,
    );

    return paymentDataBuilder.buildFormData(
      paymentEntity: paymentEntity,
    );
  }
}
