part of 'commission_rule_delete_cubit.dart';

class CommissionRuleDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const CommissionRuleDeleteState({this.formStatus = const InitialFormState()});

  CommissionRuleDeleteState copyWith({FormSubmissionState? formStatus}) =>
      CommissionRuleDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
