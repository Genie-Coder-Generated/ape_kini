part of 'shop_category_delete_cubit.dart';

class ShopCategoryDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ShopCategoryDeleteState({this.formStatus = const InitialFormState()});

  ShopCategoryDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ShopCategoryDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
