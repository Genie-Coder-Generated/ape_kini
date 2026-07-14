import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:rider/domain/entities/rider_entity.dart';

class RiderImageData extends Equatable {
  final String? riderId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const RiderImageData({
    this.riderId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [riderId, pickedFile, onProgress];
}
