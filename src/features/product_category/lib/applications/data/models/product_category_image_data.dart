import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

class ProductCategoryImageData extends Equatable {
  final String? productCategoryId;
  final String shopCategoryId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ProductCategoryImageData({
    this.productCategoryId,
    required this.shopCategoryId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props =>
      [productCategoryId, shopCategoryId, pickedFile, onProgress];
}
