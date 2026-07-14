import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';

class DeliveryImageData extends Equatable {
  final String? deliveryId;
  final String shopId;
  final String branchId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const DeliveryImageData({
    this.deliveryId,
    required this.shopId,
    required this.branchId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [deliveryId, shopId, branchId, pickedFile, onProgress];
}
