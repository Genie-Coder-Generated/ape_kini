part of 'attendance_delete_cubit.dart';

class AttendanceDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const AttendanceDeleteState({this.formStatus = const InitialFormState()});

  AttendanceDeleteState copyWith({FormSubmissionState? formStatus}) =>
      AttendanceDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
