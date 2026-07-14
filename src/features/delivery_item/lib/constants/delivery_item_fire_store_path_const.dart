class DeliveryItemFireStorePathConst {
  static String deliveryItemCollection({
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) =>
      'shops/$shopId/branches/$branchId/deliveries/$deliveryId/delivery_items';

  static String deliveryItemById(
          {required String shopId,
          required String branchId,
          required String deliveryId,
          required String deliveryItemId}) =>
      '${deliveryItemCollection(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      )}/$deliveryItemId';
}
