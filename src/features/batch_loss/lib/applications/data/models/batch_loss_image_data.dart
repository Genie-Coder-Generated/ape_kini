import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';

class BatchLossImageData extends Equatable {
  final String? batchLossId;
  final String shopId;
  final String branchId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const BatchLossImageData({
    this.batchLossId,
    required this.shopId,
    required this.branchId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [batchLossId, shopId, branchId, pickedFile, onProgress];
}
