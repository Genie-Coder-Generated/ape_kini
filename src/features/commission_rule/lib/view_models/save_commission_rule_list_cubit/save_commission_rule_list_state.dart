part of 'save_commission_rule_list_cubit.dart';

abstract class SaveCommissionRuleListState extends Equatable {
  const SaveCommissionRuleListState();
}

class SaveCommissionRuleListInitial extends SaveCommissionRuleListState {
  @override
  List<Object> get props => [];
}

class CommissionRuleSaving extends SaveCommissionRuleListState {
  @override
  List<Object?> get props => [];
}

class CommissionRuleSaved extends SaveCommissionRuleListState {
  final String? commissionRuleId;

  const CommissionRuleSaved({this.commissionRuleId});
  @override
  List<Object?> get props => [commissionRuleId];
}

class CommissionRuleListSaving extends SaveCommissionRuleListState {
  @override
  List<Object?> get props => [];
}

class CommissionRuleListSaved extends SaveCommissionRuleListState {
  @override
  List<Object?> get props => [];
}

class CommissionRuleSavingFailed extends SaveCommissionRuleListState {
  final String message;

  const CommissionRuleSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class CommissionRuleSubmissionFailed extends SaveCommissionRuleListState {
  final String message;

  const CommissionRuleSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
