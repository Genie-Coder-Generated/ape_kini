import 'package:equatable/equatable.dart';
import 'package:rider/domain/entities/rider_entity.dart';

import 'package:cross_file/cross_file.dart';

class RiderFormData extends Equatable {
  final RiderEntity riderEntity;

  final XFile? pickedFile;

  const RiderFormData({
    required this.riderEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [riderEntity, pickedFile];
}
