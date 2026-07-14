import 'package:equatable/equatable.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:cross_file/cross_file.dart';

class ShopCategoryFormData extends Equatable {
  final ShopCategoryEntity shopCategoryEntity;

  final XFile? pickedFile;

  const ShopCategoryFormData({
    required this.shopCategoryEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [shopCategoryEntity, pickedFile];
}
