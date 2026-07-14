import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:commission_rule/applications/data/models/commission_rule_form_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_delete_data.dart';
import 'package:commission_rule/applications/data/models/commission_rule_list_query.dart';
import 'package:commission_rule/applications/data/models/commission_rule_query.dart';
import 'package:commission_rule/data/data_sources/fire_store_data_sources/i_data_sources/i_commission_rule_service_fire_store_data_source.dart';

import '../../data/models/commission_rule_model.dart';
import '../entities/commission_rule_entity.dart';
import 'i_repositories/i_commission_rule_repository.dart';

class CommissionRuleRepositoryFireStoreDataSourceImpl
    implements ICommissionRuleRepository {
  CommissionRuleRepositoryFireStoreDataSourceImpl(
      {required this.iCommissionRuleServiceFireStoreDataSource});

  final ICommissionRuleServiceFireStoreDataSource
      iCommissionRuleServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveCommissionRule(
      CommissionRuleFormData commissionRuleFormData) async {
    try {
      CommissionRuleEntity commissionRuleEntity =
          commissionRuleFormData.commissionRuleEntity;
      final CommissionRuleModel commissionRuleModel =
          CommissionRuleModel.fromJson(commissionRuleEntity.toJson());

      final String? commissionRuleId =
          await iCommissionRuleServiceFireStoreDataSource.saveCommissionRule(
        commissionRule: commissionRuleModel,
      );

      if (commissionRuleId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(commissionRuleId);
    } catch (e) {
      debugPrint(
          'CommissionRuleRepositoryFireStoreDataSourceImpl | saveCommissionRule | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateCommissionRule(
      CommissionRuleFormData commissionRuleFormData) async {
    try {
      CommissionRuleEntity commissionRuleEntity =
          commissionRuleFormData.commissionRuleEntity;
      final CommissionRuleModel commissionRuleModel =
          CommissionRuleModel.fromJson(commissionRuleEntity.toJson());

      bool isUpdated =
          await iCommissionRuleServiceFireStoreDataSource.updateCommissionRule(
        commissionRule: commissionRuleModel,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'CommissionRuleRepositoryFireStoreDataSourceImpl | updateCommissionRule | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteCommissionRule(
      CommissionRuleDeleteData commissionRuleDeleteData) async {
    try {
      String commissionRuleId = commissionRuleDeleteData.commissionRuleId;

      bool hasDeleted =
          await iCommissionRuleServiceFireStoreDataSource.deleteCommissionRule(
        commissionRuleId: commissionRuleId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'CommissionRuleRepositoryFireStoreDataSourceImpl | deleteCommissionRule | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, CommissionRuleEntity>> getCommissionRule(
      CommissionRuleQuery commissionRuleQuery) async {
    try {
      final String? commissionRuleId = commissionRuleQuery.commissionRuleId;

      if (commissionRuleId == null) {
        return const Left<FireStoreDbFailure, CommissionRuleEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final CommissionRuleEntity? commissionRule =
          await iCommissionRuleServiceFireStoreDataSource.getCommissionRule(
        commissionRuleId: commissionRuleId,
      );

      if (commissionRule == null) {
        return const Left<DbFailure, CommissionRuleEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, CommissionRuleEntity>(commissionRule);
    } catch (e) {
      debugPrint(
          'CommissionRuleRepositoryFireStoreDataSourceImpl | getCommissionRule | error: $e');
      return const Left<DbFailure, CommissionRuleEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<CommissionRuleEntity>>> getStreamAllCommissionRules(
      CommissionRuleListQuery commissionRuleListQuery) {
    try {
      return optionOf<Stream<List<CommissionRuleEntity>>>(
          iCommissionRuleServiceFireStoreDataSource
              .getStreamAllCommissionRules());
    } catch (e) {
      debugPrint(
          'CommissionRuleRepositoryFireStoreDataSourceImpl | getStreamAllCommissionRules | error: $e');
      return none();
    }
  }
}
