part of 'edit_batch_loss_cubit.dart';

class EditBatchLossState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? batchLossId;
  final String? shopId;
  final String? branchId;

  const EditBatchLossState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.batchLossId,
    this.shopId,
    this.branchId,
  });

  EditBatchLossState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? batchLossId,
    String? shopId,
    String? branchId,
  }) {
    return EditBatchLossState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      batchLossId: batchLossId ?? this.batchLossId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        batchLossId,
        shopId,
        branchId,
      ];
}
