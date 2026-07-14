class AdminFireStorePathConst {
  static String adminCollection = 'admins';

  static String adminById({required String adminId}) =>
      '$adminCollection/$adminId';
}
