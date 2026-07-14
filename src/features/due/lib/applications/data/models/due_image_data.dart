import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:due/domain/entities/due_entity.dart';

class DueImageData extends Equatable {
  final String? dueId;
  final String shopId;
  final String customerId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const DueImageData({
    this.dueId,
    required this.shopId,
    required this.customerId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [dueId, shopId, customerId, pickedFile, onProgress];
}
