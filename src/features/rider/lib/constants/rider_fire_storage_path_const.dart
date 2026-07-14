class RiderFireStoragePathConst {
  static String riderCollection = 'riders';

  static String riderById({required String riderId}) =>
      '$riderCollection/$riderId';
}
