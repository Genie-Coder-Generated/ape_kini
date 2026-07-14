import 'package:equatable/equatable.dart';
import 'package:customer/domain/entities/customer_entity.dart';

import 'package:cross_file/cross_file.dart';

class CustomerFormData extends Equatable {
  final CustomerEntity customerEntity;

  final String shopId;

  final XFile? pickedFile;

  const CustomerFormData({
    required this.customerEntity,
    required this.shopId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [customerEntity, shopId, pickedFile];
}
