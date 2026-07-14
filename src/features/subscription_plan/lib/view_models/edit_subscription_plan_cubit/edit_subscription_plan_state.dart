part of 'edit_subscription_plan_cubit.dart';

class EditSubscriptionPlanState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? subscriptionPlanId;

  const EditSubscriptionPlanState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.subscriptionPlanId,
  });

  EditSubscriptionPlanState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? subscriptionPlanId,
  }) {
    return EditSubscriptionPlanState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      subscriptionPlanId: subscriptionPlanId ?? this.subscriptionPlanId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        subscriptionPlanId,
      ];
}
