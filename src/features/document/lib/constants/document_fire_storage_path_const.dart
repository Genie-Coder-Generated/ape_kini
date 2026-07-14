class DocumentFireStoragePathConst {
  static String documentCollection({
    required String riderId,
  }) =>
      'riders/$riderId/documents';

  static String documentById(
          {required String riderId, required String documentId}) =>
      'riders/$riderId/documents/$documentId';
}
