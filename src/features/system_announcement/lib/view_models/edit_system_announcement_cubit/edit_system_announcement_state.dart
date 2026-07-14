part of 'edit_system_announcement_cubit.dart';

class EditSystemAnnouncementState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? systemAnnouncementId;

  const EditSystemAnnouncementState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.systemAnnouncementId,
  });

  EditSystemAnnouncementState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? systemAnnouncementId,
  }) {
    return EditSystemAnnouncementState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      systemAnnouncementId: systemAnnouncementId ?? this.systemAnnouncementId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        systemAnnouncementId,
      ];
}
