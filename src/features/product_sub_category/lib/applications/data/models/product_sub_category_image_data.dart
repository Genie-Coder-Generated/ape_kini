import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

class ProductSubCategoryImageData extends Equatable {
  final String? productSubCategoryId;
  final String shopCategoryId;
  final String productCategoryId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ProductSubCategoryImageData({
    this.productSubCategoryId,
    required this.shopCategoryId,
    required this.productCategoryId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [
        productSubCategoryId,
        shopCategoryId,
        productCategoryId,
        pickedFile,
        onProgress
      ];
}
