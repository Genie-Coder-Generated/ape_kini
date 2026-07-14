import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:payment_ref/applications/data/models/payment_ref_form_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_delete_data.dart';
import 'package:payment_ref/applications/data/models/payment_ref_list_query.dart';
import 'package:payment_ref/applications/data/models/payment_ref_query.dart';
import 'package:payment_ref/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_ref_service_fire_store_data_source.dart';

import '../../data/models/payment_ref_model.dart';
import '../entities/payment_ref_entity.dart';
import 'i_repositories/i_payment_ref_repository.dart';

class PaymentRefRepositoryFireStoreDataSourceImpl
    implements IPaymentRefRepository {
  PaymentRefRepositoryFireStoreDataSourceImpl(
      {required this.iPaymentRefServiceFireStoreDataSource});

  final IPaymentRefServiceFireStoreDataSource
      iPaymentRefServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> savePaymentRef(
      PaymentRefFormData paymentRefFormData) async {
    try {
      PaymentRefEntity paymentRefEntity = paymentRefFormData.paymentRefEntity;
      final PaymentRefModel paymentRefModel =
          PaymentRefModel.fromJson(paymentRefEntity.toJson());

      final String shopId = paymentRefFormData.shopId;

      final String? paymentRefId =
          await iPaymentRefServiceFireStoreDataSource.savePaymentRef(
        paymentRef: paymentRefModel,
        shopId: shopId,
      );

      if (paymentRefId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(paymentRefId);
    } catch (e) {
      debugPrint(
          'PaymentRefRepositoryFireStoreDataSourceImpl | savePaymentRef | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updatePaymentRef(
      PaymentRefFormData paymentRefFormData) async {
    try {
      PaymentRefEntity paymentRefEntity = paymentRefFormData.paymentRefEntity;
      final PaymentRefModel paymentRefModel =
          PaymentRefModel.fromJson(paymentRefEntity.toJson());

      final String shopId = paymentRefFormData.shopId;

      bool isUpdated =
          await iPaymentRefServiceFireStoreDataSource.updatePaymentRef(
        paymentRef: paymentRefModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'PaymentRefRepositoryFireStoreDataSourceImpl | updatePaymentRef | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deletePaymentRef(
      PaymentRefDeleteData paymentRefDeleteData) async {
    try {
      String paymentRefId = paymentRefDeleteData.paymentRefId;

      String shopId = paymentRefDeleteData.shopId;

      bool hasDeleted =
          await iPaymentRefServiceFireStoreDataSource.deletePaymentRef(
        paymentRefId: paymentRefId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'PaymentRefRepositoryFireStoreDataSourceImpl | deletePaymentRef | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, PaymentRefEntity>> getPaymentRef(
      PaymentRefQuery paymentRefQuery) async {
    try {
      final String? paymentRefId = paymentRefQuery.paymentRefId;

      final String? shopId = paymentRefQuery.shopId;

      if (paymentRefId == null || shopId == null) {
        return const Left<FireStoreDbFailure, PaymentRefEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final PaymentRefEntity? paymentRef =
          await iPaymentRefServiceFireStoreDataSource.getPaymentRef(
        paymentRefId: paymentRefId,
        shopId: shopId,
      );

      if (paymentRef == null) {
        return const Left<DbFailure, PaymentRefEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, PaymentRefEntity>(paymentRef);
    } catch (e) {
      debugPrint(
          'PaymentRefRepositoryFireStoreDataSourceImpl | getPaymentRef | error: $e');
      return const Left<DbFailure, PaymentRefEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<PaymentRefEntity>>> getStreamAllPaymentRefs(
      PaymentRefListQuery paymentRefListQuery) {
    try {
      final String? shopId = paymentRefListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<PaymentRefEntity>>>(
          iPaymentRefServiceFireStoreDataSource.getStreamAllPaymentRefs(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'PaymentRefRepositoryFireStoreDataSourceImpl | getStreamAllPaymentRefs | error: $e');
      return none();
    }
  }
}
