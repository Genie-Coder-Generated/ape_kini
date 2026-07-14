import 'package:product_sub_category/data/models/product_sub_category_model.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

abstract class IProductSubCategoryServiceFireStoreDataSource {
  Future<String?> saveProductSubCategory({
    required ProductSubCategoryModel productSubCategory,
    required String shopCategoryId,
    required String productCategoryId,
  });

  Future<bool> updateProductSubCategory({
    required ProductSubCategoryModel productSubCategory,
    required String shopCategoryId,
    required String productCategoryId,
  });

  Future<bool> deleteProductSubCategory({
    required String productSubCategoryId,
    required String shopCategoryId,
    required String productCategoryId,
  });

  Future<ProductSubCategoryEntity?> getProductSubCategory({
    required String productSubCategoryId,
    required String shopCategoryId,
    required String productCategoryId,
  });

  Stream<List<ProductSubCategoryEntity>>? getStreamAllProductSubCategories({
    required String shopCategoryId,
    required String productCategoryId,
  });
}
