import 'package:re_payment/data/models/re_payment_model.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

abstract class IRePaymentServiceFireStoreDataSource {
  Future<String?> saveRePayment({
    required RePaymentModel rePayment,
    required String shopId,
    required String customerId,
  });

  Future<bool> updateRePayment({
    required RePaymentModel rePayment,
    required String shopId,
    required String customerId,
  });

  Future<bool> deleteRePayment({
    required String rePaymentId,
    required String shopId,
    required String customerId,
  });

  Future<RePaymentEntity?> getRePayment({
    required String rePaymentId,
    required String shopId,
    required String customerId,
  });

  Stream<List<RePaymentEntity>>? getStreamAllRePayments({
    required String shopId,
    required String customerId,
  });
}
