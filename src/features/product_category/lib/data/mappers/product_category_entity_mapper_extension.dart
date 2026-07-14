import 'package:product_category/data/models/product_category_model.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

extension ProductCategoryModelToEntity on ProductCategoryModel {
  ProductCategoryEntity toEntity() {
    return ProductCategoryEntity(
        categoryId: categoryId,
        id: id,
        image: image,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}

extension ProductCategoryEntityToModel on ProductCategoryEntity {
  ProductCategoryModel toModel() {
    return ProductCategoryModel(
        categoryId: categoryId,
        id: id,
        image: image,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt);
  }
}
