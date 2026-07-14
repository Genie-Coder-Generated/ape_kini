part of 'edit_delivery_item_cubit.dart';

class EditDeliveryItemState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? deliveryItemId;
  final String? shopId;
  final String? branchId;
  final String? deliveryId;

  const EditDeliveryItemState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.deliveryItemId,
    this.shopId,
    this.branchId,
    this.deliveryId,
  });

  EditDeliveryItemState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? deliveryItemId,
    String? shopId,
    String? branchId,
    String? deliveryId,
  }) {
    return EditDeliveryItemState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      deliveryItemId: deliveryItemId ?? this.deliveryItemId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
      deliveryId: deliveryId ?? this.deliveryId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        deliveryItemId,
        shopId,
        branchId,
        deliveryId,
      ];
}
