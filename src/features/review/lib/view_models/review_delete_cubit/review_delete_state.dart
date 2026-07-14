part of 'review_delete_cubit.dart';

class ReviewDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const ReviewDeleteState({this.formStatus = const InitialFormState()});

  ReviewDeleteState copyWith({FormSubmissionState? formStatus}) =>
      ReviewDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
