part of 'edit_inventory_cubit.dart';

class EditInventoryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? inventoryId;
  final String? shopId;
  final String? branchId;

  const EditInventoryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.inventoryId,
    this.shopId,
    this.branchId,
  });

  EditInventoryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? inventoryId,
    String? shopId,
    String? branchId,
  }) {
    return EditInventoryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      inventoryId: inventoryId ?? this.inventoryId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        inventoryId,
        shopId,
        branchId,
      ];
}
