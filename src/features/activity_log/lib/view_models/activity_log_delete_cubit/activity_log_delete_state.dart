part of 'activity_log_delete_cubit.dart';

class ActivityLogDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ActivityLogDeleteState({this.formStatus = const InitialFormState()});

  ActivityLogDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ActivityLogDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
