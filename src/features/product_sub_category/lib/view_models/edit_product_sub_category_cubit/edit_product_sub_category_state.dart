part of 'edit_product_sub_category_cubit.dart';

class EditProductSubCategoryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? productSubCategoryId;
  final String? shopCategoryId;
  final String? productCategoryId;

  const EditProductSubCategoryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.productSubCategoryId,
    this.shopCategoryId,
    this.productCategoryId,
  });

  EditProductSubCategoryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? productSubCategoryId,
    String? shopCategoryId,
    String? productCategoryId,
  }) {
    return EditProductSubCategoryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      productSubCategoryId: productSubCategoryId ?? this.productSubCategoryId,
      shopCategoryId: shopCategoryId ?? this.shopCategoryId,
      productCategoryId: productCategoryId ?? this.productCategoryId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        productSubCategoryId,
        shopCategoryId,
        productCategoryId,
      ];
}
