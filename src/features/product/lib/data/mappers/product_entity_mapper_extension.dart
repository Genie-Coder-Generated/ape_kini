import 'package:product/data/models/product_model.dart';
import 'package:product/domain/entities/product_entity.dart';

extension ProductModelToEntity on ProductModel {
  ProductEntity toEntity() {
    return ProductEntity(
        productVariants: productVariants,
        sellingMeasurements: sellingMeasurements,
        id: id,
        imgUrl: imgUrl,
        name: name,
        barCode: barCode,
        brand: brand,
        vat: vat,
        duration: duration,
        ratingCount: ratingCount,
        rating: rating,
        isActive: isActive,
        isFeatured: isFeatured,
        createdAt: createdAt,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        productCategory: productCategory,
        durationUnit: durationUnit,
        sellingUnit: sellingUnit,
        productType: productType,
        description: description);
  }
}

extension ProductEntityToModel on ProductEntity {
  ProductModel toModel() {
    return ProductModel(
        productVariants: productVariants,
        sellingMeasurements: sellingMeasurements,
        id: id,
        imgUrl: imgUrl,
        name: name,
        barCode: barCode,
        brand: brand,
        vat: vat,
        duration: duration,
        ratingCount: ratingCount,
        rating: rating,
        isActive: isActive,
        isFeatured: isFeatured,
        createdAt: createdAt,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        productCategory: productCategory,
        durationUnit: durationUnit,
        sellingUnit: sellingUnit,
        productType: productType,
        description: description);
  }
}
