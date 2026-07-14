import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:admin/domain/entities/admin_entity.dart';

class AdminImageData extends Equatable {
  final String? adminId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const AdminImageData({
    this.adminId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [adminId, pickedFile, onProgress];
}
