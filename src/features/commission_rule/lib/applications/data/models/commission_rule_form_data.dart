import 'package:equatable/equatable.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';

class CommissionRuleFormData extends Equatable {
  final CommissionRuleEntity commissionRuleEntity;

  const CommissionRuleFormData({
    required this.commissionRuleEntity,
  });

  @override
  List<Object?> get props => [
        commissionRuleEntity,
      ];
}
