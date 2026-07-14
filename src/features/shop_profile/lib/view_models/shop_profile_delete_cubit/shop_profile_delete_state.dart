part of 'shop_profile_delete_cubit.dart';

class ShopProfileDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ShopProfileDeleteState({this.formStatus = const InitialFormState()});

  ShopProfileDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ShopProfileDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
