import 'package:equatable/equatable.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';

import 'package:cross_file/cross_file.dart';

class RePaymentFormData extends Equatable {
  final RePaymentEntity rePaymentEntity;

  final String shopId;
  final String customerId;

  final XFile? pickedFile;

  const RePaymentFormData({
    required this.rePaymentEntity,
    required this.shopId,
    required this.customerId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [rePaymentEntity, shopId, customerId, pickedFile];
}
