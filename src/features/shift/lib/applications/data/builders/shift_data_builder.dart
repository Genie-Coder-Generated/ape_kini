import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/domain/entities/shift_entity.dart';

import 'i_builder/i_shift_data_builder.dart';

class ShiftDataBuilder implements IShiftDataBuilder {
  const ShiftDataBuilder();

  @override
  ShiftFormData? buildFormData({
    required ShiftEntity? shiftEntity,
    required String? riderId,
  }) {
    if (shiftEntity == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return ShiftFormData(
      shiftEntity: shiftEntity,
      riderId: riderId,
    );
  }

  @override
  ShiftDeleteData? buildDeleteData({
    required String? shiftId,
    required String? riderId,
  }) {
    if (shiftId == null || riderId == null || riderId.isEmpty) {
      return null;
    }

    return ShiftDeleteData(
      shiftId: shiftId,
      riderId: riderId,
    );
  }
}
