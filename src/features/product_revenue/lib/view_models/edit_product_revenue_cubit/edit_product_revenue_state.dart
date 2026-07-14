part of 'edit_product_revenue_cubit.dart';

class EditProductRevenueState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? productRevenueId;
  final String? shopId;
  final String? productId;

  const EditProductRevenueState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.productRevenueId,
    this.shopId,
    this.productId,
  });

  EditProductRevenueState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? productRevenueId,
    String? shopId,
    String? productId,
  }) {
    return EditProductRevenueState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      productRevenueId: productRevenueId ?? this.productRevenueId,
      shopId: shopId ?? this.shopId,
      productId: productId ?? this.productId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        productRevenueId,
        shopId,
        productId,
      ];
}
