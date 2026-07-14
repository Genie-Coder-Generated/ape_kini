part of 'edit_commission_rule_cubit.dart';

class EditCommissionRuleState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? commissionRuleId;

  const EditCommissionRuleState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.commissionRuleId,
  });

  EditCommissionRuleState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? commissionRuleId,
  }) {
    return EditCommissionRuleState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      commissionRuleId: commissionRuleId ?? this.commissionRuleId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        commissionRuleId,
      ];
}
