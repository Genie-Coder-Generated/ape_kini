part of 'edit_admin_cubit.dart';

class EditAdminState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? adminId;

  const EditAdminState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.adminId,
  });

  EditAdminState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? adminId,
  }) {
    return EditAdminState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      adminId: adminId ?? this.adminId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        adminId,
      ];
}
