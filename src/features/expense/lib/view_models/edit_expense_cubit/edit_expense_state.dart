part of 'edit_expense_cubit.dart';

class EditExpenseState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? expenseId;
  final String? shopId;
  final String? branchId;

  const EditExpenseState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.expenseId,
    this.shopId,
    this.branchId,
  });

  EditExpenseState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? expenseId,
    String? shopId,
    String? branchId,
  }) {
    return EditExpenseState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      expenseId: expenseId ?? this.expenseId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        expenseId,
        shopId,
        branchId,
      ];
}
