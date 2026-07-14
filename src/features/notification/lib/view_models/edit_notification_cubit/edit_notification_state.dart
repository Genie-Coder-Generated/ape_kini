part of 'edit_notification_cubit.dart';

class EditNotificationState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? notificationId;

  const EditNotificationState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.notificationId,
  });

  EditNotificationState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? notificationId,
  }) {
    return EditNotificationState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      notificationId: notificationId ?? this.notificationId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        notificationId,
      ];
}
