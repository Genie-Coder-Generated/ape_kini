part of 'edit_salary_cubit.dart';

class EditSalaryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? salaryId;
  final String? shopId;
  final String? staffId;

  const EditSalaryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.salaryId,
    this.shopId,
    this.staffId,
  });

  EditSalaryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? salaryId,
    String? shopId,
    String? staffId,
  }) {
    return EditSalaryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      salaryId: salaryId ?? this.salaryId,
      shopId: shopId ?? this.shopId,
      staffId: staffId ?? this.staffId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        salaryId,
        shopId,
        staffId,
      ];
}
