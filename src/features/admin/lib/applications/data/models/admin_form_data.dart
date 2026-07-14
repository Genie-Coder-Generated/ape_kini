import 'package:equatable/equatable.dart';
import 'package:admin/domain/entities/admin_entity.dart';

import 'package:cross_file/cross_file.dart';

class AdminFormData extends Equatable {
  final AdminEntity adminEntity;

  final XFile? pickedFile;

  const AdminFormData({
    required this.adminEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [adminEntity, pickedFile];
}
