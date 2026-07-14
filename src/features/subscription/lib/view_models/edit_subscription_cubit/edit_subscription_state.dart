part of 'edit_subscription_cubit.dart';

class EditSubscriptionState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? subscriptionId;
  final String? shopId;

  const EditSubscriptionState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.subscriptionId,
    this.shopId,
  });

  EditSubscriptionState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? subscriptionId,
    String? shopId,
  }) {
    return EditSubscriptionState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      subscriptionId: subscriptionId ?? this.subscriptionId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        subscriptionId,
        shopId,
      ];
}
