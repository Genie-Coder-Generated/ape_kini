import 'package:payment_ref/data/models/payment_ref_model.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';

abstract class IPaymentRefServiceFireStoreDataSource {
  Future<String?> savePaymentRef({
    required PaymentRefModel paymentRef,
    required String shopId,
  });

  Future<bool> updatePaymentRef({
    required PaymentRefModel paymentRef,
    required String shopId,
  });

  Future<bool> deletePaymentRef({
    required String paymentRefId,
    required String shopId,
  });

  Future<PaymentRefEntity?> getPaymentRef({
    required String paymentRefId,
    required String shopId,
  });

  Stream<List<PaymentRefEntity>>? getStreamAllPaymentRefs({
    required String shopId,
  });
}
