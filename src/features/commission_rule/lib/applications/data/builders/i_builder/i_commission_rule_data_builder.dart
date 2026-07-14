import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

abstract class ICommissionRuleDataBuilder {
  /// Builds form data for saving or updating
  CommissionRuleFormData? buildFormData({
    required CommissionRuleEntity? commissionRuleEntity,
  });

  /// Builds delete request data
  CommissionRuleDeleteData? buildDeleteData({
    required String? commissionRuleId,
  });
}
