import 'package:product/data/models/product_model.dart';
import 'package:product/domain/entities/product_entity.dart';

abstract class IProductServiceFireStoreDataSource {
  Future<String?> saveProduct({
    required ProductModel product,
    required String shopId,
  });

  Future<bool> updateProduct({
    required ProductModel product,
    required String shopId,
  });

  Future<bool> deleteProduct({
    required String productId,
    required String shopId,
  });

  Future<ProductEntity?> getProduct({
    required String productId,
    required String shopId,
  });

  Stream<List<ProductEntity>>? getStreamAllProducts({
    required String shopId,
  });
}
