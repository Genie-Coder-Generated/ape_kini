part of 'edit_payment_ref_cubit.dart';

class EditPaymentRefState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? paymentRefId;
  final String? shopId;

  const EditPaymentRefState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.paymentRefId,
    this.shopId,
  });

  EditPaymentRefState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? paymentRefId,
    String? shopId,
  }) {
    return EditPaymentRefState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      paymentRefId: paymentRefId ?? this.paymentRefId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        paymentRefId,
        shopId,
      ];
}
