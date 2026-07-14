import 'package:user/data/models/user_model.dart';
import 'package:user/domain/entities/user_entity.dart';

extension UserModelToEntity on UserModel {
  UserEntity toEntity() {
    return UserEntity(
        uid: uid,
        avatarUrl: avatarUrl,
        name: name,
        preferredLanguage: preferredLanguage,
        email: email,
        mobile: mobile,
        totalPurchases: totalPurchases,
        totalSales: totalSales,
        isActive: isActive,
        isBlocked: isBlocked,
        location: location,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        userType: userType);
  }
}

extension UserEntityToModel on UserEntity {
  UserModel toModel() {
    return UserModel(
        uid: uid,
        avatarUrl: avatarUrl,
        name: name,
        preferredLanguage: preferredLanguage,
        email: email,
        mobile: mobile,
        totalPurchases: totalPurchases,
        totalSales: totalSales,
        isActive: isActive,
        isBlocked: isBlocked,
        location: location,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        userType: userType);
  }
}
