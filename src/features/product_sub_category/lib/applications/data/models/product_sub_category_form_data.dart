import 'package:equatable/equatable.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

import 'package:cross_file/cross_file.dart';

class ProductSubCategoryFormData extends Equatable {
  final ProductSubCategoryEntity productSubCategoryEntity;

  final String shopCategoryId;
  final String productCategoryId;

  final XFile? pickedFile;

  const ProductSubCategoryFormData({
    required this.productSubCategoryEntity,
    required this.shopCategoryId,
    required this.productCategoryId,
    this.pickedFile,
  });

  @override
  List<Object?> get props =>
      [productSubCategoryEntity, shopCategoryId, productCategoryId, pickedFile];
}
