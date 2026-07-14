part of 'edit_shop_cubit.dart';

class EditShopState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? shopId;

  const EditShopState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.shopId,
  });

  EditShopState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? shopId,
  }) {
    return EditShopState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        shopId,
      ];
}
