import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

import 'i_builder/i_commission_rule_data_builder.dart';

class CommissionRuleDataBuilder implements ICommissionRuleDataBuilder {
  const CommissionRuleDataBuilder();

  @override
  CommissionRuleFormData? buildFormData({
    required CommissionRuleEntity? commissionRuleEntity,
  }) {
    if (commissionRuleEntity == null) {
      return null;
    }

    return CommissionRuleFormData(
      commissionRuleEntity: commissionRuleEntity,
    );
  }

  @override
  CommissionRuleDeleteData? buildDeleteData({
    required String? commissionRuleId,
  }) {
    if (commissionRuleId == null) {
      return null;
    }

    return CommissionRuleDeleteData(
      commissionRuleId: commissionRuleId,
    );
  }
}
