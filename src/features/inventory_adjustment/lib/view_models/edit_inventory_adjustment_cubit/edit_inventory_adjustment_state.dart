part of 'edit_inventory_adjustment_cubit.dart';

class EditInventoryAdjustmentState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? inventoryAdjustmentId;
  final String? shopId;

  const EditInventoryAdjustmentState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.inventoryAdjustmentId,
    this.shopId,
  });

  EditInventoryAdjustmentState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? inventoryAdjustmentId,
    String? shopId,
  }) {
    return EditInventoryAdjustmentState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      inventoryAdjustmentId:
          inventoryAdjustmentId ?? this.inventoryAdjustmentId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        inventoryAdjustmentId,
        shopId,
      ];
}
