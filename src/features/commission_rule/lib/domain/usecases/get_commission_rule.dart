import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:commission_rule/domain/entities/commission_rule_entity.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';
import 'package:commission_rule/applications/data/models/commission_rule_query.dart';

class GetCommissionRule
    implements IEitherUseCase<CommissionRuleEntity, CommissionRuleQuery> {
  final ICommissionRuleRepository _iCommissionRuleRepository;

  GetCommissionRule(this._iCommissionRuleRepository);

  @override
  Future<Either<IFailure, CommissionRuleEntity>> call(
          CommissionRuleQuery params) async =>
      _iCommissionRuleRepository.getCommissionRule(params);
}
