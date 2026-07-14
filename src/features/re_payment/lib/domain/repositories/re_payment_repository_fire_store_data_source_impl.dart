import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:re_payment/applications/data/models/re_payment_form_data.dart';
import 'package:re_payment/applications/data/models/re_payment_delete_data.dart';
import 'package:re_payment/applications/data/models/re_payment_list_query.dart';
import 'package:re_payment/applications/data/models/re_payment_query.dart';
import 'package:re_payment/data/data_sources/fire_store_data_sources/i_data_sources/i_re_payment_service_fire_store_data_source.dart';

import '../../data/models/re_payment_model.dart';
import '../entities/re_payment_entity.dart';
import 'i_repositories/i_re_payment_repository.dart';

class RePaymentRepositoryFireStoreDataSourceImpl
    implements IRePaymentRepository {
  RePaymentRepositoryFireStoreDataSourceImpl(
      {required this.iRePaymentServiceFireStoreDataSource});

  final IRePaymentServiceFireStoreDataSource
      iRePaymentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveRePayment(
      RePaymentFormData rePaymentFormData) async {
    try {
      RePaymentEntity rePaymentEntity = rePaymentFormData.rePaymentEntity;
      final RePaymentModel rePaymentModel =
          RePaymentModel.fromJson(rePaymentEntity.toJson());

      final String shopId = rePaymentFormData.shopId;

      final String customerId = rePaymentFormData.customerId;

      final String? rePaymentId =
          await iRePaymentServiceFireStoreDataSource.saveRePayment(
        rePayment: rePaymentModel,
        shopId: shopId,
        customerId: customerId,
      );

      if (rePaymentId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(rePaymentId);
    } catch (e) {
      debugPrint(
          'RePaymentRepositoryFireStoreDataSourceImpl | saveRePayment | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateRePayment(
      RePaymentFormData rePaymentFormData) async {
    try {
      RePaymentEntity rePaymentEntity = rePaymentFormData.rePaymentEntity;
      final RePaymentModel rePaymentModel =
          RePaymentModel.fromJson(rePaymentEntity.toJson());

      final String shopId = rePaymentFormData.shopId;

      final String customerId = rePaymentFormData.customerId;

      bool isUpdated =
          await iRePaymentServiceFireStoreDataSource.updateRePayment(
        rePayment: rePaymentModel,
        shopId: shopId,
        customerId: customerId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'RePaymentRepositoryFireStoreDataSourceImpl | updateRePayment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRePayment(
      RePaymentDeleteData rePaymentDeleteData) async {
    try {
      String rePaymentId = rePaymentDeleteData.rePaymentId;

      String shopId = rePaymentDeleteData.shopId;

      String customerId = rePaymentDeleteData.customerId;

      bool hasDeleted =
          await iRePaymentServiceFireStoreDataSource.deleteRePayment(
        rePaymentId: rePaymentId,
        shopId: shopId,
        customerId: customerId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'RePaymentRepositoryFireStoreDataSourceImpl | deleteRePayment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, RePaymentEntity>> getRePayment(
      RePaymentQuery rePaymentQuery) async {
    try {
      final String? rePaymentId = rePaymentQuery.rePaymentId;

      final String? shopId = rePaymentQuery.shopId;

      final String? customerId = rePaymentQuery.customerId;

      if (rePaymentId == null || shopId == null || customerId == null) {
        return const Left<FireStoreDbFailure, RePaymentEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final RePaymentEntity? rePayment =
          await iRePaymentServiceFireStoreDataSource.getRePayment(
        rePaymentId: rePaymentId,
        shopId: shopId,
        customerId: customerId,
      );

      if (rePayment == null) {
        return const Left<DbFailure, RePaymentEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, RePaymentEntity>(rePayment);
    } catch (e) {
      debugPrint(
          'RePaymentRepositoryFireStoreDataSourceImpl | getRePayment | error: $e');
      return const Left<DbFailure, RePaymentEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<RePaymentEntity>>> getStreamAllRePayments(
      RePaymentListQuery rePaymentListQuery) {
    try {
      final String? shopId = rePaymentListQuery.shopId;

      final String? customerId = rePaymentListQuery.customerId;

      if (shopId == null || customerId == null) {
        return none();
      }

      return optionOf<Stream<List<RePaymentEntity>>>(
          iRePaymentServiceFireStoreDataSource.getStreamAllRePayments(
        shopId: shopId,
        customerId: customerId,
      ));
    } catch (e) {
      debugPrint(
          'RePaymentRepositoryFireStoreDataSourceImpl | getStreamAllRePayments | error: $e');
      return none();
    }
  }
}
