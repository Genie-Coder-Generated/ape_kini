import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

class RePaymentImageData extends Equatable {
  final String? rePaymentId;
  final String shopId;
  final String customerId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const RePaymentImageData({
    this.rePaymentId,
    required this.shopId,
    required this.customerId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [rePaymentId, shopId, customerId, pickedFile, onProgress];
}
