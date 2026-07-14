import 'package:equatable/equatable.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

import 'package:cross_file/cross_file.dart';

class DeliveryFormData extends Equatable {
  final DeliveryEntity deliveryEntity;

  final String shopId;
  final String branchId;

  final XFile? pickedFile;

  const DeliveryFormData({
    required this.deliveryEntity,
    required this.shopId,
    required this.branchId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [deliveryEntity, shopId, branchId, pickedFile];
}
