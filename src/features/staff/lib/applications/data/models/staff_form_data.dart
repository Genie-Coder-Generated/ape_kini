import 'package:equatable/equatable.dart';
import 'package:staff/domain/entities/staff_entity.dart';

import 'package:cross_file/cross_file.dart';

class StaffFormData extends Equatable {
  final StaffEntity staffEntity;

  final String shopId;

  final XFile? pickedFile;

  const StaffFormData({
    required this.staffEntity,
    required this.shopId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [staffEntity, shopId, pickedFile];
}
