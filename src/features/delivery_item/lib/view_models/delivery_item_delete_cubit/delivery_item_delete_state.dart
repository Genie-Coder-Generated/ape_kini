part of 'delivery_item_delete_cubit.dart';

class DeliveryItemDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const DeliveryItemDeleteState({this.formStatus = const InitialFormState()});

  DeliveryItemDeleteState copyWith({FormSubmissionState? formStatus}) =>
      DeliveryItemDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
