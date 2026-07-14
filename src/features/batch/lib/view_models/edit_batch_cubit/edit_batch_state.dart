part of 'edit_batch_cubit.dart';

class EditBatchState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? batchId;
  final String? shopId;
  final String? productId;

  const EditBatchState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.batchId,
    this.shopId,
    this.productId,
  });

  EditBatchState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? batchId,
    String? shopId,
    String? productId,
  }) {
    return EditBatchState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      batchId: batchId ?? this.batchId,
      shopId: shopId ?? this.shopId,
      productId: productId ?? this.productId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        batchId,
        shopId,
        productId,
      ];
}
