class InventoryFireStorePathConst {
  static String inventoryCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/inventory';

  static String inventoryById(
          {required String shopId,
          required String branchId,
          required String inventoryId}) =>
      '${inventoryCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$inventoryId';
}
