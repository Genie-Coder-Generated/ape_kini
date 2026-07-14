import 'package:sell_transaction/data/models/sell_transaction_model.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

abstract class ISellTransactionServiceFireStoreDataSource {
  Future<String?> saveSellTransaction({
    required SellTransactionModel sellTransaction,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateSellTransaction({
    required SellTransactionModel sellTransaction,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteSellTransaction({
    required String sellTransactionId,
    required String shopId,
    required String branchId,
  });

  Future<SellTransactionEntity?> getSellTransaction({
    required String sellTransactionId,
    required String shopId,
    required String branchId,
  });

  Future<List<SellTransactionEntity>?> getAllSellTransactions({
    required String shopId,
    required String branchId,
  });
}
