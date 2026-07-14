part of 'edit_activity_log_cubit.dart';

class EditActivityLogState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? activityLogId;

  const EditActivityLogState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.activityLogId,
  });

  EditActivityLogState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? activityLogId,
  }) {
    return EditActivityLogState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      activityLogId: activityLogId ?? this.activityLogId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        activityLogId,
      ];
}
