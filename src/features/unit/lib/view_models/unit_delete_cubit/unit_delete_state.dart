part of 'unit_delete_cubit.dart';

class UnitDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const UnitDeleteState({this.formStatus = const InitialFormState()});

  UnitDeleteState copyWith({FormSubmissionState? formStatus}) =>
      UnitDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
