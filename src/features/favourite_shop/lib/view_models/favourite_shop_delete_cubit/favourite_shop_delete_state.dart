part of 'favourite_shop_delete_cubit.dart';

class FavouriteShopDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const FavouriteShopDeleteState({this.formStatus = const InitialFormState()});

  FavouriteShopDeleteState copyWith({FormSubmissionState? formStatus}) =>
      FavouriteShopDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
