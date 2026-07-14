class DeliveryFireStorePathConst {
  static String deliveryCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/deliveries';

  static String deliveryById(
          {required String shopId,
          required String branchId,
          required String deliveryId}) =>
      '${deliveryCollection(
        shopId: shopId,
        branchId: branchId,
      )}/$deliveryId';
}
