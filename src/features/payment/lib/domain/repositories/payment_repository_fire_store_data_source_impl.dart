import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:payment/applications/data/models/payment_form_data.dart';
import 'package:payment/applications/data/models/payment_delete_data.dart';
import 'package:payment/applications/data/models/payment_list_query.dart';
import 'package:payment/applications/data/models/payment_query.dart';
import 'package:payment/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_service_fire_store_data_source.dart';

import '../../data/models/payment_model.dart';
import '../entities/payment_entity.dart';
import 'i_repositories/i_payment_repository.dart';

class PaymentRepositoryFireStoreDataSourceImpl implements IPaymentRepository {
  PaymentRepositoryFireStoreDataSourceImpl(
      {required this.iPaymentServiceFireStoreDataSource});

  final IPaymentServiceFireStoreDataSource iPaymentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> savePayment(
      PaymentFormData paymentFormData) async {
    try {
      PaymentEntity paymentEntity = paymentFormData.paymentEntity;
      final PaymentModel paymentModel =
          PaymentModel.fromJson(paymentEntity.toJson());

      final String? paymentId =
          await iPaymentServiceFireStoreDataSource.savePayment(
        payment: paymentModel,
      );

      if (paymentId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(paymentId);
    } catch (e) {
      debugPrint(
          'PaymentRepositoryFireStoreDataSourceImpl | savePayment | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updatePayment(
      PaymentFormData paymentFormData) async {
    try {
      PaymentEntity paymentEntity = paymentFormData.paymentEntity;
      final PaymentModel paymentModel =
          PaymentModel.fromJson(paymentEntity.toJson());

      bool isUpdated = await iPaymentServiceFireStoreDataSource.updatePayment(
        payment: paymentModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'PaymentRepositoryFireStoreDataSourceImpl | updatePayment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deletePayment(
      PaymentDeleteData paymentDeleteData) async {
    try {
      String paymentId = paymentDeleteData.paymentId;

      bool hasDeleted = await iPaymentServiceFireStoreDataSource.deletePayment(
        paymentId: paymentId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'PaymentRepositoryFireStoreDataSourceImpl | deletePayment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, PaymentEntity>> getPayment(
      PaymentQuery paymentQuery) async {
    try {
      final String? paymentId = paymentQuery.paymentId;

      if (paymentId == null) {
        return const Left<FireStoreDbFailure, PaymentEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final PaymentEntity? payment =
          await iPaymentServiceFireStoreDataSource.getPayment(
        paymentId: paymentId,
      );

      if (payment == null) {
        return const Left<DbFailure, PaymentEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, PaymentEntity>(payment);
    } catch (e) {
      debugPrint(
          'PaymentRepositoryFireStoreDataSourceImpl | getPayment | error: $e');
      return const Left<DbFailure, PaymentEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<PaymentEntity>>> getStreamAllPayments(
      PaymentListQuery paymentListQuery) {
    try {
      return optionOf<Stream<List<PaymentEntity>>>(
          iPaymentServiceFireStoreDataSource.getStreamAllPayments());
    } catch (e) {
      debugPrint(
          'PaymentRepositoryFireStoreDataSourceImpl | getStreamAllPayments | error: $e');
      return none();
    }
  }
}
