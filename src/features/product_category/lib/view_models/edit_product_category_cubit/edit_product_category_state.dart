part of 'edit_product_category_cubit.dart';

class EditProductCategoryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? productCategoryId;
  final String? shopCategoryId;

  const EditProductCategoryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.productCategoryId,
    this.shopCategoryId,
  });

  EditProductCategoryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? productCategoryId,
    String? shopCategoryId,
  }) {
    return EditProductCategoryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      productCategoryId: productCategoryId ?? this.productCategoryId,
      shopCategoryId: shopCategoryId ?? this.shopCategoryId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        productCategoryId,
        shopCategoryId,
      ];
}
