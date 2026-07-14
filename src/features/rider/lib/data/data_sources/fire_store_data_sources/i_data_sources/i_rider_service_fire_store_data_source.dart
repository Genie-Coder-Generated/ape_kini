import 'package:rider/data/models/rider_model.dart';
import 'package:rider/domain/entities/rider_entity.dart';

abstract class IRiderServiceFireStoreDataSource {
  Future<String?> saveRider({
    required RiderModel rider,
  });

  Future<bool> updateRider({
    required RiderModel rider,
  });

  Future<bool> deleteRider({
    required String riderId,
  });

  Future<RiderEntity?> getRider({
    required String riderId,
  });

  Stream<List<RiderEntity>>? getStreamAllRiders();
}
