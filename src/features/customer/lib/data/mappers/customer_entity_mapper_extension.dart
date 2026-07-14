import 'package:customer/data/models/customer_model.dart';
import 'package:customer/domain/entities/customer_entity.dart';

extension CustomerModelToEntity on CustomerModel {
  CustomerEntity toEntity() {
    return CustomerEntity(
        id: id,
        imgUrl: imgUrl,
        name: name,
        totalDue: totalDue,
        email: email,
        phoneNumber: phoneNumber,
        totalPaid: totalPaid,
        totalPurchases: totalPurchases,
        permittedDueAmount: permittedDueAmount,
        loyaltyPoints: loyaltyPoints,
        dateOfBirth: dateOfBirth,
        lastPurchaseDate: lastPurchaseDate,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        gender: gender,
        customerType: customerType,
        notes: notes);
  }
}

extension CustomerEntityToModel on CustomerEntity {
  CustomerModel toModel() {
    return CustomerModel(
        id: id,
        imgUrl: imgUrl,
        name: name,
        totalDue: totalDue,
        email: email,
        phoneNumber: phoneNumber,
        totalPaid: totalPaid,
        totalPurchases: totalPurchases,
        permittedDueAmount: permittedDueAmount,
        loyaltyPoints: loyaltyPoints,
        dateOfBirth: dateOfBirth,
        lastPurchaseDate: lastPurchaseDate,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        gender: gender,
        customerType: customerType,
        notes: notes);
  }
}
