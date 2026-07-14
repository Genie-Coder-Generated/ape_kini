class MeasurementFireStorePathConst {
  static String measurementCollection = 'measurements';

  static String measurementById({required String measurementId}) =>
      '$measurementCollection/$measurementId';
}
