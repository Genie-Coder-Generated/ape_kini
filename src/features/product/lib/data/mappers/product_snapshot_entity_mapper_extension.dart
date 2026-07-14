import 'package:product/data/models/product_snapshot_model.dart';
import 'package:product/domain/entities/product_snapshot_entity.dart';

extension ProductSnapshotModelToEntity on ProductSnapshotModel {
  ProductSnapshotEntity toEntity() {
    return ProductSnapshotEntity(
        productId: productId,
        productImage: productImage,
        productName: productName,
        brand: brand,
        duration: duration,
        variant: variant,
        shopCategory: shopCategory,
        productCategory: productCategory,
        productSubCategory: productSubCategory,
        durationUnit: durationUnit,
        productType: productType);
  }
}

extension ProductSnapshotEntityToModel on ProductSnapshotEntity {
  ProductSnapshotModel toModel() {
    return ProductSnapshotModel(
        productId: productId,
        productImage: productImage,
        productName: productName,
        brand: brand,
        duration: duration,
        variant: variant,
        shopCategory: shopCategory,
        productCategory: productCategory,
        productSubCategory: productSubCategory,
        durationUnit: durationUnit,
        productType: productType);
  }
}
