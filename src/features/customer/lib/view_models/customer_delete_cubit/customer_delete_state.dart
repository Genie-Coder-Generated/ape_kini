part of 'customer_delete_cubit.dart';

class CustomerDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const CustomerDeleteState({this.formStatus = const InitialFormState()});

  CustomerDeleteState copyWith({FormSubmissionState? formStatus}) =>
      CustomerDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
