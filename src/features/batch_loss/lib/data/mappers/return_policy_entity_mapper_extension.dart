import 'package:batch_loss/data/models/return_policy_model.dart';
import 'package:batch_loss/domain/entities/return_policy_entity.dart';

extension ReturnPolicyModelToEntity on ReturnPolicyModel {
  ReturnPolicyEntity toEntity() {
    return ReturnPolicyEntity(
        allowedReasons: allowedReasons,
        disallowedReasons: disallowedReasons,
        maxDaysAfterPurchase: maxDaysAfterPurchase,
        allowReturn: allowReturn);
  }
}

extension ReturnPolicyEntityToModel on ReturnPolicyEntity {
  ReturnPolicyModel toModel() {
    return ReturnPolicyModel(
        allowedReasons: allowedReasons,
        disallowedReasons: disallowedReasons,
        maxDaysAfterPurchase: maxDaysAfterPurchase,
        allowReturn: allowReturn);
  }
}
