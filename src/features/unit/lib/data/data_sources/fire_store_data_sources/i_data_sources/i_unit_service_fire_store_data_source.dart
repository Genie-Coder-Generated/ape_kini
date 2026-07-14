import 'package:unit/data/models/unit_model.dart';
import 'package:unit/domain/entities/unit_entity.dart';

abstract class IUnitServiceFireStoreDataSource {
  Future<String?> saveUnit({
    required UnitModel unit,
    required String measurementId,
  });

  Future<bool> updateUnit({
    required UnitModel unit,
    required String measurementId,
  });

  Future<bool> deleteUnit({
    required String unitId,
    required String measurementId,
  });

  Future<UnitEntity?> getUnit({
    required String unitId,
    required String measurementId,
  });

  Future<List<UnitEntity>?> getAllUnits({
    required String measurementId,
  });
}
