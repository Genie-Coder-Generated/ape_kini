part of 'edit_delivery_cubit.dart';

class EditDeliveryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? deliveryId;
  final String? shopId;
  final String? branchId;

  const EditDeliveryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.deliveryId,
    this.shopId,
    this.branchId,
  });

  EditDeliveryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? deliveryId,
    String? shopId,
    String? branchId,
  }) {
    return EditDeliveryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      deliveryId: deliveryId ?? this.deliveryId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        deliveryId,
        shopId,
        branchId,
      ];
}
