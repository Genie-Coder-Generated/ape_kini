part of 'edit_cart_item_cubit.dart';

class EditCartItemState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? cartItemId;
  final String? shopId;

  const EditCartItemState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.cartItemId,
    this.shopId,
  });

  EditCartItemState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? cartItemId,
    String? shopId,
  }) {
    return EditCartItemState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      cartItemId: cartItemId ?? this.cartItemId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        cartItemId,
        shopId,
      ];
}
