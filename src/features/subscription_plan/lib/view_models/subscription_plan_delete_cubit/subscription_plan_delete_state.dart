part of 'subscription_plan_delete_cubit.dart';

class SubscriptionPlanDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SubscriptionPlanDeleteState(
      {this.formStatus = const InitialFormState()});

  SubscriptionPlanDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SubscriptionPlanDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
