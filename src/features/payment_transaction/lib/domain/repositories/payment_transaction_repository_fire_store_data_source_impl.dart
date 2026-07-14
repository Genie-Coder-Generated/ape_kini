import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_form_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_delete_data.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_list_query.dart';
import 'package:payment_transaction/applications/data/models/payment_transaction_query.dart';
import 'package:payment_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_transaction_service_fire_store_data_source.dart';

import '../../data/models/payment_transaction_model.dart';
import '../entities/payment_transaction_entity.dart';
import 'i_repositories/i_payment_transaction_repository.dart';

class PaymentTransactionRepositoryFireStoreDataSourceImpl
    implements IPaymentTransactionRepository {
  PaymentTransactionRepositoryFireStoreDataSourceImpl(
      {required this.iPaymentTransactionServiceFireStoreDataSource});

  final IPaymentTransactionServiceFireStoreDataSource
      iPaymentTransactionServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> savePaymentTransaction(
      PaymentTransactionFormData paymentTransactionFormData) async {
    try {
      PaymentTransactionEntity paymentTransactionEntity =
          paymentTransactionFormData.paymentTransactionEntity;
      final PaymentTransactionModel paymentTransactionModel =
          PaymentTransactionModel.fromJson(paymentTransactionEntity.toJson());

      final String paymentId = paymentTransactionFormData.paymentId;

      final String? paymentTransactionId =
          await iPaymentTransactionServiceFireStoreDataSource
              .savePaymentTransaction(
        paymentTransaction: paymentTransactionModel,
        paymentId: paymentId,
      );

      if (paymentTransactionId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(paymentTransactionId);
    } catch (e) {
      debugPrint(
          'PaymentTransactionRepositoryFireStoreDataSourceImpl | savePaymentTransaction | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updatePaymentTransaction(
      PaymentTransactionFormData paymentTransactionFormData) async {
    try {
      PaymentTransactionEntity paymentTransactionEntity =
          paymentTransactionFormData.paymentTransactionEntity;
      final PaymentTransactionModel paymentTransactionModel =
          PaymentTransactionModel.fromJson(paymentTransactionEntity.toJson());

      final String paymentId = paymentTransactionFormData.paymentId;

      bool isUpdated = await iPaymentTransactionServiceFireStoreDataSource
          .updatePaymentTransaction(
        paymentTransaction: paymentTransactionModel,
        paymentId: paymentId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'PaymentTransactionRepositoryFireStoreDataSourceImpl | updatePaymentTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deletePaymentTransaction(
      PaymentTransactionDeleteData paymentTransactionDeleteData) async {
    try {
      String paymentTransactionId =
          paymentTransactionDeleteData.paymentTransactionId;

      String paymentId = paymentTransactionDeleteData.paymentId;

      bool hasDeleted = await iPaymentTransactionServiceFireStoreDataSource
          .deletePaymentTransaction(
        paymentTransactionId: paymentTransactionId,
        paymentId: paymentId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'PaymentTransactionRepositoryFireStoreDataSourceImpl | deletePaymentTransaction | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, PaymentTransactionEntity>> getPaymentTransaction(
      PaymentTransactionQuery paymentTransactionQuery) async {
    try {
      final String? paymentTransactionId =
          paymentTransactionQuery.paymentTransactionId;

      final String? paymentId = paymentTransactionQuery.paymentId;

      if (paymentTransactionId == null || paymentId == null) {
        return const Left<FireStoreDbFailure, PaymentTransactionEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final PaymentTransactionEntity? paymentTransaction =
          await iPaymentTransactionServiceFireStoreDataSource
              .getPaymentTransaction(
        paymentTransactionId: paymentTransactionId,
        paymentId: paymentId,
      );

      if (paymentTransaction == null) {
        return const Left<DbFailure, PaymentTransactionEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, PaymentTransactionEntity>(paymentTransaction);
    } catch (e) {
      debugPrint(
          'PaymentTransactionRepositoryFireStoreDataSourceImpl | getPaymentTransaction | error: $e');
      return const Left<DbFailure, PaymentTransactionEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<PaymentTransactionEntity>>>
      getStreamAllPaymentTransactions(
          PaymentTransactionListQuery paymentTransactionListQuery) {
    try {
      final String? paymentId = paymentTransactionListQuery.paymentId;

      if (paymentId == null) {
        return none();
      }

      return optionOf<Stream<List<PaymentTransactionEntity>>>(
          iPaymentTransactionServiceFireStoreDataSource
              .getStreamAllPaymentTransactions(
        paymentId: paymentId,
      ));
    } catch (e) {
      debugPrint(
          'PaymentTransactionRepositoryFireStoreDataSourceImpl | getStreamAllPaymentTransactions | error: $e');
      return none();
    }
  }
}
