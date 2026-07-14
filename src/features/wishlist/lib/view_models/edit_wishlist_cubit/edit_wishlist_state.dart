part of 'edit_wishlist_cubit.dart';

class EditWishlistState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? wishlistId;

  const EditWishlistState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.wishlistId,
  });

  EditWishlistState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? wishlistId,
  }) {
    return EditWishlistState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      wishlistId: wishlistId ?? this.wishlistId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        wishlistId,
      ];
}
