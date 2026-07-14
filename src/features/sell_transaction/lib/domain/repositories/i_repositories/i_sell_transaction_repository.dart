import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_list_query.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_query.dart';

import '../../entities/sell_transaction_entity.dart';

abstract class ISellTransactionRepository {
  Future<Either<IFailure, String>> saveSellTransaction(
      SellTransactionFormData sellTransactionFormData);
  Future<Either<IFailure, bool>> updateSellTransaction(
      SellTransactionFormData sellTransactionFormData);
  Future<Either<IFailure, bool>> deleteSellTransaction(
      SellTransactionDeleteData sellTransactionDeleteData);
  Future<Either<IFailure, SellTransactionEntity>> getSellTransaction(
      SellTransactionQuery sellTransactionQuery);

  Future<Either<IFailure, List<SellTransactionEntity>>> getAllSellTransactions(
      SellTransactionListQuery sellTransactionListQuery);
}
