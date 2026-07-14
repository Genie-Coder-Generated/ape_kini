part of 'product_delete_cubit.dart';

class ProductDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ProductDeleteState({this.formStatus = const InitialFormState()});

  ProductDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ProductDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
