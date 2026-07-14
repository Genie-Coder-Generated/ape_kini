part of 'edit_payment_cubit.dart';

class EditPaymentState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? paymentId;

  const EditPaymentState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.paymentId,
  });

  EditPaymentState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? paymentId,
  }) {
    return EditPaymentState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      paymentId: paymentId ?? this.paymentId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        paymentId,
      ];
}
