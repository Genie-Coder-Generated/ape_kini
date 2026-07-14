part of 'edit_staff_cubit.dart';

class EditStaffState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? staffId;
  final String? shopId;

  const EditStaffState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.staffId,
    this.shopId,
  });

  EditStaffState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? staffId,
    String? shopId,
  }) {
    return EditStaffState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      staffId: staffId ?? this.staffId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        staffId,
        shopId,
      ];
}
