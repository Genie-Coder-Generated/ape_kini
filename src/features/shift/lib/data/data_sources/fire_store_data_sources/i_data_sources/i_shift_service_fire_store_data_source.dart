import 'package:shift/data/models/shift_model.dart';
import 'package:shift/domain/entities/shift_entity.dart';

abstract class IShiftServiceFireStoreDataSource {
  Future<String?> saveShift({
    required ShiftModel shift,
    required String riderId,
  });

  Future<bool> updateShift({
    required ShiftModel shift,
    required String riderId,
  });

  Future<bool> deleteShift({
    required String shiftId,
    required String riderId,
  });

  Future<ShiftEntity?> getShift({
    required String shiftId,
    required String riderId,
  });

  Stream<List<ShiftEntity>>? getStreamAllShifts({
    required String riderId,
  });
}
