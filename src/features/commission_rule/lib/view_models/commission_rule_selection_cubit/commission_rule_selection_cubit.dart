import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:commission_rule/constants/commission_rule_router_path_const.dart';

// CommissionRule selection state class
part 'commission_rule_selection_state.dart';

// Start CommissionRule Selection Cubit from here
class CommissionRuleSelectionCubit extends Cubit<CommissionRuleSelectionState>
    implements Disposable {
  CommissionRuleSelectionCubit() : super(CommissionRuleSelectInitial());

  void selectCommissionRule(
      {required CommissionRuleEntity commissionRuleEntity}) {
    debugPrint(
        'SelectCommissionRuleCubit | selectCommissionRule | ${commissionRuleEntity.toString()}');
    emit(CommissionRuleSelected(commissionRuleEntity));
  }

  void unSelectCommissionRule() => emit(CommissionRuleUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
