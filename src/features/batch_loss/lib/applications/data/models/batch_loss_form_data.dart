import 'package:equatable/equatable.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

import 'package:cross_file/cross_file.dart';

class BatchLossFormData extends Equatable {
  final BatchLossEntity batchLossEntity;

  final String shopId;
  final String branchId;

  final XFile? pickedFile;

  const BatchLossFormData({
    required this.batchLossEntity,
    required this.shopId,
    required this.branchId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [batchLossEntity, shopId, branchId, pickedFile];
}
