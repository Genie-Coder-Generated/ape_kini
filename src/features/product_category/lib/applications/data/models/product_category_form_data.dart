import 'package:equatable/equatable.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:cross_file/cross_file.dart';

class ProductCategoryFormData extends Equatable {
  final ProductCategoryEntity productCategoryEntity;

  final String shopCategoryId;

  final XFile? pickedFile;

  const ProductCategoryFormData({
    required this.productCategoryEntity,
    required this.shopCategoryId,
    this.pickedFile,
  });

  @override
  List<Object?> get props =>
      [productCategoryEntity, shopCategoryId, pickedFile];
}
