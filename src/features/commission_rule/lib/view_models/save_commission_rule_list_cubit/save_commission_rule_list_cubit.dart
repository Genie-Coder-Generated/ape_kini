import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:commission_rule/commission_rule.dart';
import 'package:commission_rule/applications/managers/commission_rule_data_manager.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';

// CommissionRule save list item state
part 'save_commission_rule_list_state.dart';

// Start CommissionRule Save List Item Cubit from here
class SaveCommissionRuleListCubit extends Cubit<SaveCommissionRuleListState> {
  SaveCommissionRuleListCubit({
    required this.commissionRuleDataManager,
  }) : super(SaveCommissionRuleListInitial());

  final CommissionRuleDataManager commissionRuleDataManager;

  Future<void> saveCommissionRules(
      {required List<CommissionRuleEntity> commissionRules}) async {
    emit(CommissionRuleListSaving());

    for (var commissionRuleEntity in commissionRules) {
      emit(CommissionRuleSaving());

      final CommissionRuleFormData commissionRuleFormData =
          CommissionRuleFormData(
        commissionRuleEntity: commissionRuleEntity,
      );

      commissionRuleDataManager.saveCommissionRuleInfo(
          commissionRuleFormData: commissionRuleFormData);
    }

    emit(CommissionRuleListSaved());
  }
}
