import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_list_query.dart';
import 'package:commission_rule/applications/data/models/commission_rule_query.dart';

import '../../entities/commission_rule_entity.dart';

abstract class ICommissionRuleRepository {
  Future<Either<IFailure, String>> saveCommissionRule(
      CommissionRuleFormData commissionRuleFormData);
  Future<Either<IFailure, bool>> updateCommissionRule(
      CommissionRuleFormData commissionRuleFormData);
  Future<Either<IFailure, bool>> deleteCommissionRule(
      CommissionRuleDeleteData commissionRuleDeleteData);
  Future<Either<IFailure, CommissionRuleEntity>> getCommissionRule(
      CommissionRuleQuery commissionRuleQuery);

  Option<Stream<List<CommissionRuleEntity>>> getStreamAllCommissionRules(
      CommissionRuleListQuery commissionRuleListQuery);
}
