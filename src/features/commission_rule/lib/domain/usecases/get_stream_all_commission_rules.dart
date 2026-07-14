import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';
import 'package:commission_rule/applications/data/models/commission_rule_list_query.dart';

class GetStreamAllCommissionRules
    implements
        IOptionStreamUseCase<List<CommissionRuleEntity>,
            CommissionRuleListQuery> {
  final ICommissionRuleRepository _iCommissionRuleRepository;

  GetStreamAllCommissionRules(this._iCommissionRuleRepository);

  @override
  Option<Stream<List<CommissionRuleEntity>>> call(
          CommissionRuleListQuery params) =>
      _iCommissionRuleRepository.getStreamAllCommissionRules(params);
}
