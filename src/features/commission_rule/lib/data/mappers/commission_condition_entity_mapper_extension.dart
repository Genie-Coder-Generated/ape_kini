import 'package:commission_rule/data/models/commission_condition_model.dart';
import 'package:commission_rule/domain/entities/commission_condition_entity.dart';

extension CommissionConditionModelToEntity on CommissionConditionModel {
  CommissionConditionEntity toEntity() {
    return CommissionConditionEntity(
        minOrderAmount: minOrderAmount,
        maxOrderAmount: maxOrderAmount,
        categoryRestriction: categoryRestriction);
  }
}

extension CommissionConditionEntityToModel on CommissionConditionEntity {
  CommissionConditionModel toModel() {
    return CommissionConditionModel(
        minOrderAmount: minOrderAmount,
        maxOrderAmount: maxOrderAmount,
        categoryRestriction: categoryRestriction);
  }
}
