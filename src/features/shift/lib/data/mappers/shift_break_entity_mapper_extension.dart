import 'package:shift/data/models/shift_break_model.dart';
import 'package:shift/domain/entities/shift_break_entity.dart';

extension ShiftBreakModelToEntity on ShiftBreakModel {
  ShiftBreakEntity toEntity() {
    return ShiftBreakEntity(
        reason: reason,
        duration: duration,
        breakStart: breakStart,
        breakEnd: breakEnd);
  }
}

extension ShiftBreakEntityToModel on ShiftBreakEntity {
  ShiftBreakModel toModel() {
    return ShiftBreakModel(
        reason: reason,
        duration: duration,
        breakStart: breakStart,
        breakEnd: breakEnd);
  }
}
