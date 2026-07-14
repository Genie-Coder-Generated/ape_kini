class EarningFireStorePathConst {
  static String earningCollection({
    required String riderId,
  }) =>
      'riders/$riderId/earnings';

  static String earningById(
          {required String riderId, required String earningId}) =>
      '${earningCollection(
        riderId: riderId,
      )}/$earningId';
}
