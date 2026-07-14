import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:referral/applications/data/models/referral_form_data.dart';
import 'package:referral/applications/data/models/referral_delete_data.dart';
import 'package:referral/applications/data/models/referral_list_query.dart';
import 'package:referral/applications/data/models/referral_query.dart';
import 'package:referral/data/data_sources/fire_store_data_sources/i_data_sources/i_referral_service_fire_store_data_source.dart';

import '../../data/models/referral_model.dart';
import '../entities/referral_entity.dart';
import 'i_repositories/i_referral_repository.dart';

import 'package:auth/auth.dart';

class ReferralRepositoryFireStoreDataSourceImpl implements IReferralRepository {
  ReferralRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iReferralServiceFireStoreDataSource});

  final IReferralServiceFireStoreDataSource iReferralServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveReferral(
      ReferralFormData referralFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      ReferralEntity referralEntity = referralFormData.referralEntity;
      final ReferralModel referralModel =
          ReferralModel.fromJson(referralEntity.toJson());

      final String? referralId =
          await iReferralServiceFireStoreDataSource.saveReferral(
        referral: referralModel,
        userId: userId,
      );

      if (referralId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(referralId);
    } catch (e) {
      debugPrint(
          'ReferralRepositoryFireStoreDataSourceImpl | saveReferral | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateReferral(
      ReferralFormData referralFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      ReferralEntity referralEntity = referralFormData.referralEntity;
      final ReferralModel referralModel =
          ReferralModel.fromJson(referralEntity.toJson());

      bool isUpdated = await iReferralServiceFireStoreDataSource.updateReferral(
        referral: referralModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ReferralRepositoryFireStoreDataSourceImpl | updateReferral | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteReferral(
      ReferralDeleteData referralDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String referralId = referralDeleteData.referralId;

      bool hasDeleted =
          await iReferralServiceFireStoreDataSource.deleteReferral(
        referralId: referralId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ReferralRepositoryFireStoreDataSourceImpl | deleteReferral | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ReferralEntity>> getReferral(
      ReferralQuery referralQuery) async {
    try {
      final String? referralId = referralQuery.referralId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (referralId == null || userId == null) {
        return const Left<FireStoreDbFailure, ReferralEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ReferralEntity? referral =
          await iReferralServiceFireStoreDataSource.getReferral(
        referralId: referralId,
        userId: userId,
      );

      if (referral == null) {
        return const Left<DbFailure, ReferralEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ReferralEntity>(referral);
    } catch (e) {
      debugPrint(
          'ReferralRepositoryFireStoreDataSourceImpl | getReferral | error: $e');
      return const Left<DbFailure, ReferralEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ReferralEntity>>> getStreamAllReferrals(
      ReferralListQuery referralListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<ReferralEntity>>>(
          iReferralServiceFireStoreDataSource.getStreamAllReferrals(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'ReferralRepositoryFireStoreDataSourceImpl | getStreamAllReferrals | error: $e');
      return none();
    }
  }
}
