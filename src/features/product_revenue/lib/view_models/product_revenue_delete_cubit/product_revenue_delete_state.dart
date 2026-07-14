part of 'product_revenue_delete_cubit.dart';

class ProductRevenueDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ProductRevenueDeleteState({this.formStatus = const InitialFormState()});

  ProductRevenueDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ProductRevenueDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
