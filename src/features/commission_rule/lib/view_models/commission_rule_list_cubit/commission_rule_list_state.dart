part of 'commission_rule_list_cubit.dart';

abstract class CommissionRuleListState extends Equatable {
  const CommissionRuleListState();
}

class CommissionRuleListInitial extends CommissionRuleListState {
  @override
  List<Object> get props => [];
}

class CommissionRuleListLoading extends CommissionRuleListState {
  @override
  List<Object?> get props => [];
}

class CommissionRuleListEmpty extends CommissionRuleListState {
  @override
  List<Object> get props => [];
}

class CommissionRuleListLoaded extends CommissionRuleListState {
  final List<CommissionRuleEntity> commissionRuleList;

  const CommissionRuleListLoaded({required this.commissionRuleList});

  @override
  List<Object> get props => [commissionRuleList];
}

class CommissionRuleListLoadingFailed extends CommissionRuleListState {
  final String message;

  const CommissionRuleListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
