part of 'product_category_delete_cubit.dart';

class ProductCategoryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ProductCategoryDeleteState(
      {this.formStatus = const InitialFormState()});

  ProductCategoryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ProductCategoryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
