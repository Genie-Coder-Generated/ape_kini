import 'package:equatable/equatable.dart';
import 'package:product/domain/entities/product_entity.dart';

import 'package:cross_file/cross_file.dart';

class ProductFormData extends Equatable {
  final ProductEntity productEntity;

  final String shopId;

  final XFile? pickedFile;

  const ProductFormData({
    required this.productEntity,
    required this.shopId,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [productEntity, shopId, pickedFile];
}
