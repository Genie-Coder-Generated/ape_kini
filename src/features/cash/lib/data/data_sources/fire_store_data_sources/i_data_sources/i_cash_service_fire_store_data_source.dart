import 'package:cash/data/models/cash_model.dart';
import 'package:cash/domain/entities/cash_entity.dart';

abstract class ICashServiceFireStoreDataSource {
  Future<String?> saveCash({
    required CashModel cash,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateCash({
    required CashModel cash,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteCash({
    required String cashId,
    required String shopId,
    required String branchId,
  });

  Future<CashEntity?> getCash({
    required String cashId,
    required String shopId,
    required String branchId,
  });

  Stream<List<CashEntity>>? getStreamAllCashs({
    required String shopId,
    required String branchId,
  });
}
