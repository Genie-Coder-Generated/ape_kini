part of 'edit_shop_category_cubit.dart';

class EditShopCategoryState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? shopCategoryId;

  const EditShopCategoryState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.shopCategoryId,
  });

  EditShopCategoryState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? shopCategoryId,
  }) {
    return EditShopCategoryState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      shopCategoryId: shopCategoryId ?? this.shopCategoryId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        shopCategoryId,
      ];
}
