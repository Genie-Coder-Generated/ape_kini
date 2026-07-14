import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/domain/entities/earning_entity.dart';

import 'i_builder/i_earning_data_builder.dart';

class EarningDataBuilder implements IEarningDataBuilder {
  const EarningDataBuilder();

  @override
  EarningFormData? buildFormData({
    required EarningEntity? earningEntity,
    required String? riderId,
  }) {
    if (earningEntity == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return EarningFormData(
      earningEntity: earningEntity,
      riderId: riderId,
    );
  }

  @override
  EarningDeleteData? buildDeleteData({
    required String? earningId,
    required String? riderId,
  }) {
    if (earningId == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return EarningDeleteData(
      earningId: earningId,
      riderId: riderId,
    );
  }
}
