part of 'wishlist_delete_cubit.dart';

class WishlistDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const WishlistDeleteState({this.formStatus = const InitialFormState()});

  WishlistDeleteState copyWith({FormSubmissionState? formStatus}) =>
      WishlistDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
