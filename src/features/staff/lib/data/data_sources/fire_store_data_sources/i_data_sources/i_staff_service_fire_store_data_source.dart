import 'package:staff/data/models/staff_model.dart';
import 'package:staff/domain/entities/staff_entity.dart';

abstract class IStaffServiceFireStoreDataSource {
  Future<String?> saveStaff({
    required StaffModel staff,
    required String shopId,
  });

  Future<bool> updateStaff({
    required StaffModel staff,
    required String shopId,
  });

  Future<bool> deleteStaff({
    required String staffId,
    required String shopId,
  });

  Future<StaffEntity?> getStaff({
    required String staffId,
    required String shopId,
  });

  Stream<List<StaffEntity>>? getStreamAllStaffs({
    required String shopId,
  });
}
