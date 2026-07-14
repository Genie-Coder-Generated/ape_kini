import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/view_models/commission_rule_selection_cubit/commission_rule_selection_cubit.dart';

extension CommissionRuleSelectionExtension on CommissionRuleSelectionCubit {
  CommissionRuleEntity? get selectedCommissionRule {
    final state = this.state;
    return state is CommissionRuleSelected ? state.commissionRuleEntity : null;
  }
}
