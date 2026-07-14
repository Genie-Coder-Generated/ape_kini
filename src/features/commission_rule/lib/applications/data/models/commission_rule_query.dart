import 'package:equatable/equatable.dart';

class CommissionRuleQuery extends Equatable {
  final String? commissionRuleId;

  const CommissionRuleQuery({
    this.commissionRuleId,
  });

  @override
  List<Object?> get props => [
        commissionRuleId,
      ];
}
