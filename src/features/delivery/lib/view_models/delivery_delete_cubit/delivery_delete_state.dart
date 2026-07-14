part of 'delivery_delete_cubit.dart';

class DeliveryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DeliveryDeleteState({this.formStatus = const InitialFormState()});

  DeliveryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DeliveryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
