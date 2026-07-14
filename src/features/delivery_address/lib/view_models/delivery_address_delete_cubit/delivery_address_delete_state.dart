part of 'delivery_address_delete_cubit.dart';

class DeliveryAddressDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DeliveryAddressDeleteState(
      {this.formStatus = const InitialFormState()});

  DeliveryAddressDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DeliveryAddressDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
