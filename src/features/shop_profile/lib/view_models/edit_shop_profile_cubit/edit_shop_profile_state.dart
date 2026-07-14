part of 'edit_shop_profile_cubit.dart';

class EditShopProfileState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? shopProfileId;

  const EditShopProfileState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.shopProfileId,
  });

  EditShopProfileState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? shopProfileId,
  }) {
    return EditShopProfileState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      shopProfileId: shopProfileId ?? this.shopProfileId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        shopProfileId,
      ];
}
