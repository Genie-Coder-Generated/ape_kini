import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:customer/domain/entities/customer_entity.dart';

class CustomerImageData extends Equatable {
  final String? customerId;
  final String shopId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const CustomerImageData({
    this.customerId,
    required this.shopId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [customerId, shopId, pickedFile, onProgress];
}
