import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

class ShopCategoryImageData extends Equatable {
  final String? shopCategoryId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ShopCategoryImageData({
    this.shopCategoryId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [shopCategoryId, pickedFile, onProgress];
}
