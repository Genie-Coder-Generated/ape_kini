import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_list_query.dart';
import 'package:delivery_address/applications/data/models/delivery_address_query.dart';
import 'package:delivery_address/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_address_service_fire_store_data_source.dart';

import '../../data/models/delivery_address_model.dart';
import '../entities/delivery_address_entity.dart';
import 'i_repositories/i_delivery_address_repository.dart';

import 'package:auth/auth.dart';

class DeliveryAddressRepositoryFireStoreDataSourceImpl
    implements IDeliveryAddressRepository {
  DeliveryAddressRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iDeliveryAddressServiceFireStoreDataSource});

  final IDeliveryAddressServiceFireStoreDataSource
      iDeliveryAddressServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveDeliveryAddress(
      DeliveryAddressFormData deliveryAddressFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      DeliveryAddressEntity deliveryAddressEntity =
          deliveryAddressFormData.deliveryAddressEntity;
      final DeliveryAddressModel deliveryAddressModel =
          DeliveryAddressModel.fromJson(deliveryAddressEntity.toJson());

      final String? deliveryAddressId =
          await iDeliveryAddressServiceFireStoreDataSource.saveDeliveryAddress(
        deliveryAddress: deliveryAddressModel,
        userId: userId,
      );

      if (deliveryAddressId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(deliveryAddressId);
    } catch (e) {
      debugPrint(
          'DeliveryAddressRepositoryFireStoreDataSourceImpl | saveDeliveryAddress | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateDeliveryAddress(
      DeliveryAddressFormData deliveryAddressFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      DeliveryAddressEntity deliveryAddressEntity =
          deliveryAddressFormData.deliveryAddressEntity;
      final DeliveryAddressModel deliveryAddressModel =
          DeliveryAddressModel.fromJson(deliveryAddressEntity.toJson());

      bool isUpdated = await iDeliveryAddressServiceFireStoreDataSource
          .updateDeliveryAddress(
        deliveryAddress: deliveryAddressModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'DeliveryAddressRepositoryFireStoreDataSourceImpl | updateDeliveryAddress | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteDeliveryAddress(
      DeliveryAddressDeleteData deliveryAddressDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String deliveryAddressId = deliveryAddressDeleteData.deliveryAddressId;

      bool hasDeleted = await iDeliveryAddressServiceFireStoreDataSource
          .deleteDeliveryAddress(
        deliveryAddressId: deliveryAddressId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'DeliveryAddressRepositoryFireStoreDataSourceImpl | deleteDeliveryAddress | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, DeliveryAddressEntity>> getDeliveryAddress(
      DeliveryAddressQuery deliveryAddressQuery) async {
    try {
      final String? deliveryAddressId = deliveryAddressQuery.deliveryAddressId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (deliveryAddressId == null || userId == null) {
        return const Left<FireStoreDbFailure, DeliveryAddressEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final DeliveryAddressEntity? deliveryAddress =
          await iDeliveryAddressServiceFireStoreDataSource.getDeliveryAddress(
        deliveryAddressId: deliveryAddressId,
        userId: userId,
      );

      if (deliveryAddress == null) {
        return const Left<DbFailure, DeliveryAddressEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, DeliveryAddressEntity>(deliveryAddress);
    } catch (e) {
      debugPrint(
          'DeliveryAddressRepositoryFireStoreDataSourceImpl | getDeliveryAddress | error: $e');
      return const Left<DbFailure, DeliveryAddressEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<DeliveryAddressEntity>>> getStreamAllDeliveryAddresss(
      DeliveryAddressListQuery deliveryAddressListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<DeliveryAddressEntity>>>(
          iDeliveryAddressServiceFireStoreDataSource
              .getStreamAllDeliveryAddresss(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'DeliveryAddressRepositoryFireStoreDataSourceImpl | getStreamAllDeliveryAddresss | error: $e');
      return none();
    }
  }
}
