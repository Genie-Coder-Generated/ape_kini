import 'package:due/data/models/due_model.dart';
import 'package:due/domain/entities/due_entity.dart';

abstract class IDueServiceFireStoreDataSource {
  Future<String?> saveDue({
    required DueModel due,
    required String shopId,
    required String customerId,
  });

  Future<bool> updateDue({
    required DueModel due,
    required String shopId,
    required String customerId,
  });

  Future<bool> deleteDue({
    required String dueId,
    required String shopId,
    required String customerId,
  });

  Future<DueEntity?> getDue({
    required String dueId,
    required String shopId,
    required String customerId,
  });

  Stream<List<DueEntity>>? getStreamAllDues({
    required String shopId,
    required String customerId,
  });
}
