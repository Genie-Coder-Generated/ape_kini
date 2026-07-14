import 'package:product_category/data/models/product_category_model.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';

abstract class IProductCategoryServiceFireStoreDataSource {
  Future<String?> saveProductCategory({
    required ProductCategoryModel productCategory,
    required String shopCategoryId,
  });

  Future<bool> updateProductCategory({
    required ProductCategoryModel productCategory,
    required String shopCategoryId,
  });

  Future<bool> deleteProductCategory({
    required String productCategoryId,
    required String shopCategoryId,
  });

  Future<ProductCategoryEntity?> getProductCategory({
    required String productCategoryId,
    required String shopCategoryId,
  });

  Stream<List<ProductCategoryEntity>>? getStreamAllProductCategories({
    required String shopCategoryId,
  });
}
