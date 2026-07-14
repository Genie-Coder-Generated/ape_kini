class BranchFireStorePathConst {
  static String branchCollection({
    required String shopId,
  }) =>
      'shops/$shopId/branches';

  static String branchById(
          {required String shopId, required String branchId}) =>
      '${branchCollection(
        shopId: shopId,
      )}/$branchId';
}
