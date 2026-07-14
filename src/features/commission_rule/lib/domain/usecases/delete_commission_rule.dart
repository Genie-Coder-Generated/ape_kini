import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';

class DeleteCommissionRule
    implements IEitherUseCase<bool, CommissionRuleDeleteData> {
  final ICommissionRuleRepository _iCommissionRuleRepository;

  DeleteCommissionRule(this._iCommissionRuleRepository);

  @override
  Future<Either<IFailure, bool>> call(CommissionRuleDeleteData params) async =>
      _iCommissionRuleRepository.deleteCommissionRule(params);
}
