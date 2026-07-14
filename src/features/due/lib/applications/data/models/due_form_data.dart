import 'package:equatable/equatable.dart';
import 'package:due/domain/entities/due_entity.dart';

import 'package:cross_file/cross_file.dart';

class DueFormData extends Equatable {
  final DueEntity dueEntity;

  final String shopId;
  final String customerId;

  final XFile? pickedFile;

  const DueFormData({
    required this.dueEntity,
    required this.shopId,
    required this.customerId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [dueEntity, shopId, customerId, pickedFile];
}
