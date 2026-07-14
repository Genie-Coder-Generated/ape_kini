import 'package:payment/data/models/payment_model.dart';
import 'package:payment/domain/entities/payment_entity.dart';

abstract class IPaymentServiceFireStoreDataSource {
  Future<String?> savePayment({
    required PaymentModel payment,
  });

  Future<bool> updatePayment({
    required PaymentModel payment,
  });

  Future<bool> deletePayment({
    required String paymentId,
  });

  Future<PaymentEntity?> getPayment({
    required String paymentId,
  });

  Stream<List<PaymentEntity>>? getStreamAllPayments();
}
