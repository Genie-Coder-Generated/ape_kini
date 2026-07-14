import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:staff/domain/entities/staff_entity.dart';

class StaffImageData extends Equatable {
  final String? staffId;
  final String shopId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const StaffImageData({
    this.staffId,
    required this.shopId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [staffId, shopId, pickedFile, onProgress];
}
