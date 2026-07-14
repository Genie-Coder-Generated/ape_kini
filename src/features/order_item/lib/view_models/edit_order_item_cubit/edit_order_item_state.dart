part of 'edit_order_item_cubit.dart';

class EditOrderItemState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? orderItemId;
  final String? shopId;
  final String? branchId;
  final String? orderId;

  const EditOrderItemState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.orderItemId,
    this.shopId,
    this.branchId,
    this.orderId,
  });

  EditOrderItemState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? orderItemId,
    String? shopId,
    String? branchId,
    String? orderId,
  }) {
    return EditOrderItemState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      orderItemId: orderItemId ?? this.orderItemId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
      orderId: orderId ?? this.orderId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        orderItemId,
        shopId,
        branchId,
        orderId,
      ];
}
