import 'package:product/data/models/product_variant_model.dart';
import 'package:product/domain/entities/product_variant_entity.dart';

extension ProductVariantModelToEntity on ProductVariantModel {
  ProductVariantEntity toEntity() {
    return ProductVariantEntity(
        images: images,
        color: color,
        id: id,
        name: name,
        description: description,
        size: size,
        extraPrice: extraPrice,
        isActive: isActive,
        stock: stock);
  }
}

extension ProductVariantEntityToModel on ProductVariantEntity {
  ProductVariantModel toModel() {
    return ProductVariantModel(
        images: images,
        color: color,
        id: id,
        name: name,
        description: description,
        size: size,
        extraPrice: extraPrice,
        isActive: isActive,
        stock: stock);
  }
}
