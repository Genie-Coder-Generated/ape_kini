class DeliveryHistoryFireStorePathConst {
  static String deliveryHistoryCollection({
    required String riderId,
  }) =>
      'riders/$riderId/delivery_history';

  static String deliveryHistoryById(
          {required String riderId, required String deliveryHistoryId}) =>
      '${deliveryHistoryCollection(
        riderId: riderId,
      )}/$deliveryHistoryId';
}
