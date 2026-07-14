import 'package:admin/data/models/admin_model.dart';
import 'package:admin/domain/entities/admin_entity.dart';

abstract class IAdminServiceFireStoreDataSource {
  Future<String?> saveAdmin({
    required AdminModel admin,
  });

  Future<bool> updateAdmin({
    required AdminModel admin,
  });

  Future<bool> deleteAdmin({
    required String adminId,
  });

  Future<AdminEntity?> getAdmin({
    required String adminId,
  });

  Stream<List<AdminEntity>>? getStreamAllAdmins();
}
