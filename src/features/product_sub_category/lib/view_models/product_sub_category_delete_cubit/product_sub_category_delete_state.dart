part of 'product_sub_category_delete_cubit.dart';

class ProductSubCategoryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ProductSubCategoryDeleteState(
      {this.formStatus = const InitialFormState()});

  ProductSubCategoryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ProductSubCategoryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
