import 'package:commission_rule/data/models/commission_rule_model.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

extension CommissionRuleModelToEntity on CommissionRuleModel {
  CommissionRuleEntity toEntity() {
    return CommissionRuleEntity(
        id: id,
        name: name,
        description: description,
        commissionPercent: commissionPercent,
        minAmount: minAmount,
        maxAmount: maxAmount,
        isActive: isActive,
        createdAt: createdAt,
        updatedAt: updatedAt,
        appliesTo: appliesTo);
  }
}

extension CommissionRuleEntityToModel on CommissionRuleEntity {
  CommissionRuleModel toModel() {
    return CommissionRuleModel(
        id: id,
        name: name,
        description: description,
        commissionPercent: commissionPercent,
        minAmount: minAmount,
        maxAmount: maxAmount,
        isActive: isActive,
        createdAt: createdAt,
        updatedAt: updatedAt,
        appliesTo: appliesTo);
  }
}
