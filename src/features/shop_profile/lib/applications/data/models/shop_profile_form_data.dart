import 'package:equatable/equatable.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

import 'package:cross_file/cross_file.dart';

class ShopProfileFormData extends Equatable {
  final ShopProfileEntity shopProfileEntity;

  final XFile? pickedFile;

  const ShopProfileFormData({
    required this.shopProfileEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [shopProfileEntity, pickedFile];
}
