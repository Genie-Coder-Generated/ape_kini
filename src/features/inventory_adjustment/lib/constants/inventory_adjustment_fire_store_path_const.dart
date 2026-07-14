class InventoryAdjustmentFireStorePathConst {
  static String inventoryAdjustmentCollection({
    required String shopId,
  }) =>
      'shops/$shopId/inventory_adjustments';

  static String inventoryAdjustmentById(
          {required String shopId, required String inventoryAdjustmentId}) =>
      '${inventoryAdjustmentCollection(
        shopId: shopId,
      )}/$inventoryAdjustmentId';
}
