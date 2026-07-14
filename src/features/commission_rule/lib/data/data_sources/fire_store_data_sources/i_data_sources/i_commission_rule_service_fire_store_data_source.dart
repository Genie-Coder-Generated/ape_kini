import 'package:commission_rule/data/models/commission_rule_model.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

abstract class ICommissionRuleServiceFireStoreDataSource {
  Future<String?> saveCommissionRule({
    required CommissionRuleModel commissionRule,
  });

  Future<bool> updateCommissionRule({
    required CommissionRuleModel commissionRule,
  });

  Future<bool> deleteCommissionRule({
    required String commissionRuleId,
  });

  Future<CommissionRuleEntity?> getCommissionRule({
    required String commissionRuleId,
  });

  Stream<List<CommissionRuleEntity>>? getStreamAllCommissionRules();
}
