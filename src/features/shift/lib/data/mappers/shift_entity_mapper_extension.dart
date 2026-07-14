import 'package:shift/data/models/shift_model.dart';
import 'package:shift/domain/entities/shift_entity.dart';

extension ShiftModelToEntity on ShiftModel {
  ShiftEntity toEntity() {
    return ShiftEntity(
        id: id,
        zone: zone,
        totalDeliveries: totalDeliveries,
        totalEarnings: totalEarnings,
        totalHours: totalHours,
        shiftDate: shiftDate,
        startTime: startTime,
        endTime: endTime,
        createdAt: createdAt,
        status: status);
  }
}

extension ShiftEntityToModel on ShiftEntity {
  ShiftModel toModel() {
    return ShiftModel(
        id: id,
        zone: zone,
        totalDeliveries: totalDeliveries,
        totalEarnings: totalEarnings,
        totalHours: totalHours,
        shiftDate: shiftDate,
        startTime: startTime,
        endTime: endTime,
        createdAt: createdAt,
        status: status);
  }
}
