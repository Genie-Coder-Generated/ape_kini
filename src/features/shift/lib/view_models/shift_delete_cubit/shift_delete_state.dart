part of 'shift_delete_cubit.dart';

class ShiftDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ShiftDeleteState({this.formStatus = const InitialFormState()});

  ShiftDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ShiftDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
