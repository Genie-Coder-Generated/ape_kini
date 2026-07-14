part of 'edit_sell_transaction_cubit.dart';

class EditSellTransactionState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? sellTransactionId;
  final String? shopId;
  final String? branchId;

  const EditSellTransactionState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.sellTransactionId,
    this.shopId,
    this.branchId,
  });

  EditSellTransactionState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? sellTransactionId,
    String? shopId,
    String? branchId,
  }) {
    return EditSellTransactionState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      sellTransactionId: sellTransactionId ?? this.sellTransactionId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        sellTransactionId,
        shopId,
        branchId,
      ];
}
