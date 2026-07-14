import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/domain/entities/shift_entity.dart';

abstract class IShiftDataBuilder {
  /// Builds form data for saving or updating
  ShiftFormData? buildFormData({
    required ShiftEntity? shiftEntity,
    required String? riderId,
  });

  /// Builds delete request data
  ShiftDeleteData? buildDeleteData({
    required String? shiftId,
    required String? riderId,
  });
}
