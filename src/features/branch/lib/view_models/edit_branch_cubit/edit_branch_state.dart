part of 'edit_branch_cubit.dart';

class EditBranchState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? branchId;
  final String? shopId;

  const EditBranchState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.branchId,
    this.shopId,
  });

  EditBranchState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? branchId,
    String? shopId,
  }) {
    return EditBranchState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      branchId: branchId ?? this.branchId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        branchId,
        shopId,
      ];
}
