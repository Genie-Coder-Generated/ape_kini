import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

class ShopProfileImageData extends Equatable {
  final String? shopProfileId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ShopProfileImageData({
    this.shopProfileId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [shopProfileId, pickedFile, onProgress];
}
