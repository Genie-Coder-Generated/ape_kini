part of 'edit_refund_transaction_cubit.dart';

class EditRefundTransactionState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? refundTransactionId;
  final String? shopId;
  final String? branchId;

  const EditRefundTransactionState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.refundTransactionId,
    this.shopId,
    this.branchId,
  });

  EditRefundTransactionState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? refundTransactionId,
    String? shopId,
    String? branchId,
  }) {
    return EditRefundTransactionState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      refundTransactionId: refundTransactionId ?? this.refundTransactionId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        refundTransactionId,
        shopId,
        branchId,
      ];
}
