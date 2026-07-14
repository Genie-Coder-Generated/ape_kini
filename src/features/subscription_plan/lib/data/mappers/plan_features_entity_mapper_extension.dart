import 'package:subscription_plan/data/models/plan_features_model.dart';
import 'package:subscription_plan/domain/entities/plan_features_entity.dart';

extension PlanFeaturesModelToEntity on PlanFeaturesModel {
  PlanFeaturesEntity toEntity() {
    return PlanFeaturesEntity(
        maxProducts: maxProducts,
        maxStaff: maxStaff,
        maxOrders: maxOrders,
        storageGB: storageGB,
        analyticsEnabled: analyticsEnabled,
        prioritySupport: prioritySupport,
        customDomain: customDomain);
  }
}

extension PlanFeaturesEntityToModel on PlanFeaturesEntity {
  PlanFeaturesModel toModel() {
    return PlanFeaturesModel(
        maxProducts: maxProducts,
        maxStaff: maxStaff,
        maxOrders: maxOrders,
        storageGB: storageGB,
        analyticsEnabled: analyticsEnabled,
        prioritySupport: prioritySupport,
        customDomain: customDomain);
  }
}
