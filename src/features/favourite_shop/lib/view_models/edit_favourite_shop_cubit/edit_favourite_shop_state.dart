part of 'edit_favourite_shop_cubit.dart';

class EditFavouriteShopState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? favouriteShopId;

  const EditFavouriteShopState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.favouriteShopId,
  });

  EditFavouriteShopState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? favouriteShopId,
  }) {
    return EditFavouriteShopState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      favouriteShopId: favouriteShopId ?? this.favouriteShopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        favouriteShopId,
      ];
}
