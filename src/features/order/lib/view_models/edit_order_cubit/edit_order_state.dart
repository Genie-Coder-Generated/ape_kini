part of 'edit_order_cubit.dart';

class EditOrderState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? orderId;
  final String? shopId;
  final String? branchId;

  const EditOrderState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.orderId,
    this.shopId,
    this.branchId,
  });

  EditOrderState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? orderId,
    String? shopId,
    String? branchId,
  }) {
    return EditOrderState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      orderId: orderId ?? this.orderId,
      shopId: shopId ?? this.shopId,
      branchId: branchId ?? this.branchId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        orderId,
        shopId,
        branchId,
      ];
}
