class CommissionRuleFireStorePathConst {
  static String commissionRuleCollection = 'commission_rules';

  static String commissionRuleById({required String commissionRuleId}) =>
      '$commissionRuleCollection/$commissionRuleId';
}
