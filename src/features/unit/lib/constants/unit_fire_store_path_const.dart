class UnitFireStorePathConst {
  static String unitCollection({
    required String measurementId,
  }) =>
      'measurements/$measurementId/units';

  static String unitById(
          {required String measurementId, required String unitId}) =>
      '${unitCollection(
        measurementId: measurementId,
      )}/$unitId';
}
