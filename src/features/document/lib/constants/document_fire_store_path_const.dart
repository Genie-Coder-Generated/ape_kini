class DocumentFireStorePathConst {
  static String documentCollection({
    required String riderId,
  }) =>
      'riders/$riderId/documents';

  static String documentById(
          {required String riderId, required String documentId}) =>
      '${documentCollection(
        riderId: riderId,
      )}/$documentId';
}
