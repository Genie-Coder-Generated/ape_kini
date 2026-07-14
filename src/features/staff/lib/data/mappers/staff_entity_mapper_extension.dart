import 'package:staff/data/models/staff_model.dart';
import 'package:staff/domain/entities/staff_entity.dart';

extension StaffModelToEntity on StaffModel {
  StaffEntity toEntity() {
    return StaffEntity(
        id: id,
        userId: userId,
        imgUrl: imgUrl,
        name: name,
        email: email,
        phone: phone,
        rating: rating,
        isOnline: isOnline,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        accessPermission: accessPermission,
        staffRole: staffRole,
        employmentStatus: employmentStatus,
        workingStatus: workingStatus);
  }
}

extension StaffEntityToModel on StaffEntity {
  StaffModel toModel() {
    return StaffModel(
        id: id,
        userId: userId,
        imgUrl: imgUrl,
        name: name,
        email: email,
        phone: phone,
        rating: rating,
        isOnline: isOnline,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        accessPermission: accessPermission,
        staffRole: staffRole,
        employmentStatus: employmentStatus,
        workingStatus: workingStatus);
  }
}
