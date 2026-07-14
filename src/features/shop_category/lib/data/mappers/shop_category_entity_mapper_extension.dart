import 'package:shop_category/data/models/shop_category_model.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';

extension ShopCategoryModelToEntity on ShopCategoryModel {
  ShopCategoryEntity toEntity() {
    return ShopCategoryEntity(
        id: id,
        imgUrl: imgUrl,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt,
        businessType: businessType);
  }
}

extension ShopCategoryEntityToModel on ShopCategoryEntity {
  ShopCategoryModel toModel() {
    return ShopCategoryModel(
        id: id,
        imgUrl: imgUrl,
        name: name,
        createdAt: createdAt,
        updatedAt: updatedAt,
        businessType: businessType);
  }
}
