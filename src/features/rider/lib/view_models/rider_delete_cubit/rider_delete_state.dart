part of 'rider_delete_cubit.dart';

class RiderDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const RiderDeleteState({this.formStatus = const InitialFormState()});

  RiderDeleteState copyWith({FormSubmissionState? formStatus}) =>
      RiderDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
