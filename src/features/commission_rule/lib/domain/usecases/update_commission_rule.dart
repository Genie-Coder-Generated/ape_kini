import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';

class UpdateCommissionRule
    implements IEitherUseCase<bool, CommissionRuleFormData> {
  final ICommissionRuleRepository _iCommissionRuleRepository;

  UpdateCommissionRule(this._iCommissionRuleRepository);

  @override
  Future<Either<IFailure, bool>> call(CommissionRuleFormData params) async =>
      _iCommissionRuleRepository.updateCommissionRule(params);
}
