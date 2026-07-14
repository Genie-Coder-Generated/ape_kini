part of 'subscription_delete_cubit.dart';

class SubscriptionDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SubscriptionDeleteState({this.formStatus = const InitialFormState()});

  SubscriptionDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SubscriptionDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
