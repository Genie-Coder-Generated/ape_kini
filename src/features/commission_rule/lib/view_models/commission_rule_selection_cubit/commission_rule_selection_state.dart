part of 'commission_rule_selection_cubit.dart';

abstract class CommissionRuleSelectionState extends Equatable {
  const CommissionRuleSelectionState();
}

class CommissionRuleSelectInitial extends CommissionRuleSelectionState {
  @override
  List<Object> get props => [];
}

class CommissionRuleSelected extends CommissionRuleSelectionState {
  final CommissionRuleEntity commissionRuleEntity;

  const CommissionRuleSelected(this.commissionRuleEntity);

  @override
  List<Object> get props => [commissionRuleEntity];
}

class CommissionRuleUnSelect extends CommissionRuleSelectionState {
  @override
  List<Object> get props => [];
}
