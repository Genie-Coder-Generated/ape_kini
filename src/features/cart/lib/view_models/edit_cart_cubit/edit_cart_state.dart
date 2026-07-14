part of 'edit_cart_cubit.dart';

class EditCartState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? cartId;

  const EditCartState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.cartId,
  });

  EditCartState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? cartId,
  }) {
    return EditCartState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      cartId: cartId ?? this.cartId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        cartId,
      ];
}
