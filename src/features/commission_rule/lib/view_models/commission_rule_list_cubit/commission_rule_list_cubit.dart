import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/applications/data/models/commission_rule_list_query.dart';
import 'package:commission_rule/commission_rule.dart';

// ----- CommissionRule List Cubit state ------
part 'commission_rule_list_state.dart';

// CommissionRule List Cubit
class CommissionRuleListCubit extends Cubit<CommissionRuleListState> {
  CommissionRuleListCubit({required this.getStreamAllCommissionRules})
      : super(CommissionRuleListInitial());

  final GetStreamAllCommissionRules getStreamAllCommissionRules;

  // -------- Load Stream CommissionRule List --------
  void loadAllCommissionRules() {
    debugPrint('CommissionRuleCubit | loadAllCommissionRules | ');
    getStreamAllCommissionRules.loadStreamData(
      params: CommissionRuleListQuery(),
      onLoading: () => emit(CommissionRuleListLoading()),
      onEmpty: () => emit(CommissionRuleListEmpty()),
      onSuccess: (commissionRuleList) => emit(
          CommissionRuleListLoaded(commissionRuleList: commissionRuleList)),
      onFailed: (message) =>
          emit(CommissionRuleListLoadingFailed(message: message)),
    );
  }
}
