part of 'shop_delete_cubit.dart';

class ShopDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ShopDeleteState({this.formStatus = const InitialFormState()});

  ShopDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ShopDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
