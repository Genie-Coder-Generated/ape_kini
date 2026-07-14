import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product/constants/product_fire_store_path_const.dart';
import 'i_data_sources/i_product_service_fire_store_data_source.dart';

import '../../../domain/entities/product_entity.dart';
import '../../models/product_model.dart';

class ProductServiceFireStoreDataSourceImpl
    implements IProductServiceFireStoreDataSource {
  ProductServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveProduct({
    required ProductModel product,
    required String shopId,
  }) async {
    try {
      final String collectionPath = ProductFireStorePathConst.productCollection(
        shopId: shopId,
      );

      final String? productId = await iFireStoreDbCrudService.saveDocument(
        data: product.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Product Saved Successfully',
      );
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | saveProduct | productId: $productId');

      if (productId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ProductModel(id: productId).toJson(),
          collectionPath: collectionPath,
          id: productId,
        );
        return productId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | saveProduct | Error saving Product: $e');
      return null;
    }
  }

  @override
  Future<bool> updateProduct({
    required ProductModel product,
    required String shopId,
  }) async {
    try {
      final String? productId = product.id;

      if (productId != null) {
        final String collectionPath =
            ProductFireStorePathConst.productCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: product.toJson(),
          collectionPath: collectionPath,
          id: productId,
          successTxt: 'Product updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | updateProduct | Error updating Product: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteProduct({
    required String productId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = ProductFireStorePathConst.productCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: productId,
        successTxt: 'Product deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | deleteProduct | Error deleting Product: $e');
      return false;
    }
  }

  @override
  Future<ProductEntity?> getProduct({
    required String productId,
    required String shopId,
  }) async {
    try {
      final String collectionPath = ProductFireStorePathConst.productById(
        productId: productId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: productId);

      return json != null ? ProductModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | getProduct | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ProductEntity>>? getStreamAllProducts({
    required String shopId,
  }) {
    try {
      final String collectionPath = ProductFireStorePathConst.productCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => ProductModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ProductServiceFireStoreDataSourceImpl | getStreamAllProducts | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
