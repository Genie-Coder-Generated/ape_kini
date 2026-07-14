class ExpenseFireStorePathConst {
  static String expenseCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/expenses';

  static String expenseById(
          {required String shopId,
          required String branchId,
          required String expenseId}) =>
      '${expenseCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$expenseId';
}
