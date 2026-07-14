class RiderFireStorePathConst {
  static String riderCollection = 'riders';

  static String riderById({required String riderId}) =>
      '$riderCollection/$riderId';
}
