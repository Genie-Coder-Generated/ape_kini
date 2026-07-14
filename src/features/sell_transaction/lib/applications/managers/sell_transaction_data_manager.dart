import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/constants/sell_transaction_txt_const.dart';
import 'package:sell_transaction/domain/usecases/delete_sell_transaction.dart';
import 'package:sell_transaction/domain/usecases/save_sell_transaction.dart';
import 'package:sell_transaction/domain/usecases/update_sell_transaction.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SellTransactionDataManager {
  final SaveSellTransaction saveSellTransaction;
  final UpdateSellTransaction updateSellTransaction;
  final DeleteSellTransaction deleteSellTransaction;

  SellTransactionDataManager({
    required this.saveSellTransaction,
    required this.updateSellTransaction,
    required this.deleteSellTransaction,
  });

  Future<String?> saveSellTransactionInfo({
    required SellTransactionFormData sellTransactionFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveSellTransaction(
      sellTransactionFormData,
    );

    return eitherResponse.handleReport(
      successMsg: SellTransactionTxtConst.sellTransactionSavedSuccessfully,
    );
  }

  Future<void> updateSellTransactionInfo({
    required SellTransactionFormData sellTransactionFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateSellTransaction(
      sellTransactionFormData,
    );

    eitherResponse.handleReport(
      successMsg: SellTransactionTxtConst.sellTransactionUpdatedSuccessfully,
    );
  }

  Future<void> deleteSellTransactionInfo({
    required SellTransactionDeleteData sellTransactionDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteSellTransaction(
      sellTransactionDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: SellTransactionTxtConst.sellTransactionDeletedSuccessfully,
    );
  }
}
