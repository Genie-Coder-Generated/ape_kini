part of 'edit_re_payment_cubit.dart';

class EditRePaymentState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? rePaymentId;
  final String? shopId;
  final String? customerId;

  const EditRePaymentState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.rePaymentId,
    this.shopId,
    this.customerId,
  });

  EditRePaymentState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? rePaymentId,
    String? shopId,
    String? customerId,
  }) {
    return EditRePaymentState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      rePaymentId: rePaymentId ?? this.rePaymentId,
      shopId: shopId ?? this.shopId,
      customerId: customerId ?? this.customerId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        rePaymentId,
        shopId,
        customerId,
      ];
}
