class ShiftFireStorePathConst {
  static String shiftCollection({
    required String riderId,
  }) =>
      'riders/$riderId/shifts';

  static String shiftById({required String riderId, required String shiftId}) =>
      '${shiftCollection(
        riderId: riderId,
      )}/$shiftId';
}
