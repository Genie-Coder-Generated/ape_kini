part of 'cart_item_delete_cubit.dart';

class CartItemDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const CartItemDeleteState({this.formStatus = const InitialFormState()});

  CartItemDeleteState copyWith({FormSubmissionState? formStatus}) =>
      CartItemDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
