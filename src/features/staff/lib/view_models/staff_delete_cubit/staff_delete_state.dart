part of 'staff_delete_cubit.dart';

class StaffDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const StaffDeleteState({this.formStatus = const InitialFormState()});

  StaffDeleteState copyWith({FormSubmissionState? formStatus}) =>
      StaffDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
