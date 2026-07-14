part of 'cart_delete_cubit.dart';

class CartDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const CartDeleteState({this.formStatus = const InitialFormState()});

  CartDeleteState copyWith({FormSubmissionState? formStatus}) =>
      CartDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
