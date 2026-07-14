import 'package:earning/applications/data/models/earning_delete_data.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';
import 'package:earning/domain/entities/earning_entity.dart';

abstract class IEarningDataBuilder {
  /// Builds form data for saving or updating
  EarningFormData? buildFormData({
    required EarningEntity? earningEntity,
    required String? riderId,
  });

  /// Builds delete request data
  EarningDeleteData? buildDeleteData({
    required String? earningId,
    required String? riderId,
  });
}
