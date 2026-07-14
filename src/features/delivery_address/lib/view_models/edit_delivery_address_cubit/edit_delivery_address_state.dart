part of 'edit_delivery_address_cubit.dart';

class EditDeliveryAddressState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? deliveryAddressId;

  const EditDeliveryAddressState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.deliveryAddressId,
  });

  EditDeliveryAddressState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? deliveryAddressId,
  }) {
    return EditDeliveryAddressState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      deliveryAddressId: deliveryAddressId ?? this.deliveryAddressId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        deliveryAddressId,
      ];
}
