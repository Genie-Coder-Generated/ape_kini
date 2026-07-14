part of 'notification_delete_cubit.dart';

class NotificationDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const NotificationDeleteState({this.formStatus = const InitialFormState()});

  NotificationDeleteState copyWith({FormSubmissionState? formStatus}) =>
      NotificationDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
