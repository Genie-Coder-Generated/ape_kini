import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:referral/constants/referral_fire_store_path_const.dart';
import 'i_data_sources/i_referral_service_fire_store_data_source.dart';

import '../../../domain/entities/referral_entity.dart';
import '../../models/referral_model.dart';

class ReferralServiceFireStoreDataSourceImpl
    implements IReferralServiceFireStoreDataSource {
  ReferralServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveReferral({
    required ReferralModel referral,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          ReferralFireStorePathConst.referralCollection(
        userId: userId,
      );

      final String? referralId = await iFireStoreDbCrudService.saveDocument(
        data: referral.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Referral Saved Successfully',
      );
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | saveReferral | referralId: $referralId');

      if (referralId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ReferralModel(id: referralId).toJson(),
          collectionPath: collectionPath,
          id: referralId,
        );
        return referralId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | saveReferral | Error saving Referral: $e');
      return null;
    }
  }

  @override
  Future<bool> updateReferral({
    required ReferralModel referral,
    required String userId,
  }) async {
    try {
      final String? referralId = referral.id;

      if (referralId != null) {
        final String collectionPath =
            ReferralFireStorePathConst.referralCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: referral.toJson(),
          collectionPath: collectionPath,
          id: referralId,
          successTxt: 'Referral updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | updateReferral | Error updating Referral: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteReferral({
    required String referralId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          ReferralFireStorePathConst.referralCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: referralId,
        successTxt: 'Referral deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | deleteReferral | Error deleting Referral: $e');
      return false;
    }
  }

  @override
  Future<ReferralEntity?> getReferral({
    required String referralId,
    required String userId,
  }) async {
    try {
      final String collectionPath = ReferralFireStorePathConst.referralById(
        referralId: referralId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: referralId);

      return json != null ? ReferralModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | getReferral | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ReferralEntity>>? getStreamAllReferrals({
    required String userId,
  }) {
    try {
      final String collectionPath =
          ReferralFireStorePathConst.referralCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => ReferralModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ReferralServiceFireStoreDataSourceImpl | getStreamAllReferrals | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'rewardGrantedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
