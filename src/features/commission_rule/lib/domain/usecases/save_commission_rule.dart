import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';

class SaveCommissionRule
    implements IEitherUseCase<String, CommissionRuleFormData> {
  final ICommissionRuleRepository _iCommissionRuleRepository;

  SaveCommissionRule(this._iCommissionRuleRepository);

  @override
  Future<Either<IFailure, String>> call(CommissionRuleFormData params) async =>
      _iCommissionRuleRepository.saveCommissionRule(params);
}
