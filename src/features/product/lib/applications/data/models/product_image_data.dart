import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:product/domain/entities/product_entity.dart';

class ProductImageData extends Equatable {
  final String? productId;
  final String shopId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const ProductImageData({
    this.productId,
    required this.shopId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [productId, shopId, pickedFile, onProgress];
}
