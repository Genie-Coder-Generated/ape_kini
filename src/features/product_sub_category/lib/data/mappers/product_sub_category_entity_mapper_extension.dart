import 'package:product_sub_category/data/models/product_sub_category_model.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

extension ProductSubCategoryModelToEntity on ProductSubCategoryModel {
  ProductSubCategoryEntity toEntity() {
    return ProductSubCategoryEntity(
        subCategoryId: subCategoryId,
        id: id,
        image: image,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension ProductSubCategoryEntityToModel on ProductSubCategoryEntity {
  ProductSubCategoryModel toModel() {
    return ProductSubCategoryModel(
        subCategoryId: subCategoryId,
        id: id,
        image: image,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
