import 'package:earning/data/models/earning_model.dart';
import 'package:earning/domain/entities/earning_entity.dart';

abstract class IEarningServiceFireStoreDataSource {
  Future<String?> saveEarning({
    required EarningModel earning,
    required String riderId,
  });

  Future<bool> updateEarning({
    required EarningModel earning,
    required String riderId,
  });

  Future<bool> deleteEarning({
    required String earningId,
    required String riderId,
  });

  Future<EarningEntity?> getEarning({
    required String earningId,
    required String riderId,
  });

  Stream<List<EarningEntity>>? getStreamAllEarnings({
    required String riderId,
  });
}
