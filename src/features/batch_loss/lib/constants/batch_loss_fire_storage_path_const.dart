class BatchLossFireStoragePathConst {
  static String batchLossCollection({
    required String shopId,
    required String branchId,
  }) =>
      'shops/$shopId/branches/$branchId/batch_losses';

  static String batchLossById(
          {required String shopId,
          required String branchId,
          required String batchLossId}) =>
      'shops/$shopId/branches/$branchId/batch_losses/$batchLossId';
}
