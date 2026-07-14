import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/constants/commission_rule_txt_const.dart';
import 'package:commission_rule/domain/usecases/delete_commission_rule.dart';
import 'package:commission_rule/domain/usecases/save_commission_rule.dart';
import 'package:commission_rule/domain/usecases/update_commission_rule.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class CommissionRuleDataManager {
  final SaveCommissionRule saveCommissionRule;
  final UpdateCommissionRule updateCommissionRule;
  final DeleteCommissionRule deleteCommissionRule;

  CommissionRuleDataManager({
    required this.saveCommissionRule,
    required this.updateCommissionRule,
    required this.deleteCommissionRule,
  });

  Future<String?> saveCommissionRuleInfo({
    required CommissionRuleFormData commissionRuleFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveCommissionRule(
      commissionRuleFormData,
    );

    return eitherResponse.handleReport(
      successMsg: CommissionRuleTxtConst.commissionRuleSavedSuccessfully,
    );
  }

  Future<void> updateCommissionRuleInfo({
    required CommissionRuleFormData commissionRuleFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateCommissionRule(
      commissionRuleFormData,
    );

    eitherResponse.handleReport(
      successMsg: CommissionRuleTxtConst.commissionRuleUpdatedSuccessfully,
    );
  }

  Future<void> deleteCommissionRuleInfo({
    required CommissionRuleDeleteData commissionRuleDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteCommissionRule(
      commissionRuleDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: CommissionRuleTxtConst.commissionRuleDeletedSuccessfully,
    );
  }
}
