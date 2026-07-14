part of 'edit_selling_unit_revenue_cubit.dart';

class EditSellingUnitRevenueState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? sellingUnitRevenueId;
  final String? shopId;
  final String? productId;

  const EditSellingUnitRevenueState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.sellingUnitRevenueId,
    this.shopId,
    this.productId,
  });

  EditSellingUnitRevenueState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? sellingUnitRevenueId,
    String? shopId,
    String? productId,
  }) {
    return EditSellingUnitRevenueState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      sellingUnitRevenueId: sellingUnitRevenueId ?? this.sellingUnitRevenueId,
      shopId: shopId ?? this.shopId,
      productId: productId ?? this.productId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        sellingUnitRevenueId,
        shopId,
        productId,
      ];
}
