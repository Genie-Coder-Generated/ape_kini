part of 'edit_payment_transaction_cubit.dart';

class EditPaymentTransactionState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? paymentTransactionId;
  final String? paymentId;

  const EditPaymentTransactionState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.paymentTransactionId,
    this.paymentId,
  });

  EditPaymentTransactionState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? paymentTransactionId,
    String? paymentId,
  }) {
    return EditPaymentTransactionState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      paymentTransactionId: paymentTransactionId ?? this.paymentTransactionId,
      paymentId: paymentId ?? this.paymentId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        paymentTransactionId,
        paymentId,
      ];
}
