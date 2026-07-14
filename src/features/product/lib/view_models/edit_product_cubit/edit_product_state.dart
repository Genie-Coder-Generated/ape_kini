part of 'edit_product_cubit.dart';

class EditProductState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? productId;
  final String? shopId;

  const EditProductState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.productId,
    this.shopId,
  });

  EditProductState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? productId,
    String? shopId,
  }) {
    return EditProductState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      productId: productId ?? this.productId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        productId,
        shopId,
      ];
}
