import 'package:sell_transaction/applications/data/models/sell_transaction_delete_data.dart';
import 'package:sell_transaction/applications/data/models/sell_transaction_form_data.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';

abstract class ISellTransactionDataBuilder {
  /// Builds form data for saving or updating
  SellTransactionFormData? buildFormData({
    required SellTransactionEntity? sellTransactionEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  SellTransactionDeleteData? buildDeleteData({
    required String? sellTransactionId,
    required String? shopId,
    required String? branchId,
  });
}
