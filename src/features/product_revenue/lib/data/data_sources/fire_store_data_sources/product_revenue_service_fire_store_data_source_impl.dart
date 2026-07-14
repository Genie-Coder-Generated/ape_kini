import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product_revenue/constants/product_revenue_fire_store_path_const.dart';
import 'i_data_sources/i_product_revenue_service_fire_store_data_source.dart';

import '../../../domain/entities/product_revenue_entity.dart';
import '../../models/product_revenue_model.dart';

class ProductRevenueServiceFireStoreDataSourceImpl
    implements IProductRevenueServiceFireStoreDataSource {
  ProductRevenueServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveProductRevenue({
    required ProductRevenueModel productRevenue,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          ProductRevenueFireStorePathConst.productRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      final String? productRevenueId =
          await iFireStoreDbCrudService.saveDocument(
        data: productRevenue.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ProductRevenue Saved Successfully',
      );
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | saveProductRevenue | productRevenueId: $productRevenueId');

      if (productRevenueId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ProductRevenueModel(id: productRevenueId).toJson(),
          collectionPath: collectionPath,
          id: productRevenueId,
        );
        return productRevenueId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | saveProductRevenue | Error saving ProductRevenue: $e');
      return null;
    }
  }

  @override
  Future<bool> updateProductRevenue({
    required ProductRevenueModel productRevenue,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String? productRevenueId = productRevenue.id;

      if (productRevenueId != null) {
        final String collectionPath =
            ProductRevenueFireStorePathConst.productRevenueCollection(
          shopId: shopId,
          productId: productId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: productRevenue.toJson(),
          collectionPath: collectionPath,
          id: productRevenueId,
          successTxt: 'ProductRevenue updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | updateProductRevenue | Error updating ProductRevenue: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteProductRevenue({
    required String productRevenueId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          ProductRevenueFireStorePathConst.productRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: productRevenueId,
        successTxt: 'ProductRevenue deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | deleteProductRevenue | Error deleting ProductRevenue: $e');
      return false;
    }
  }

  @override
  Future<ProductRevenueEntity?> getProductRevenue({
    required String productRevenueId,
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          ProductRevenueFireStorePathConst.productRevenueById(
        productRevenueId: productRevenueId,
        shopId: shopId,
        productId: productId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: productRevenueId);

      return json != null ? ProductRevenueModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | getProductRevenue | error: $e');
      return null;
    }
  }

  @override
  Future<List<ProductRevenueEntity>?> getAllProductRevenues({
    required String shopId,
    required String productId,
  }) async {
    try {
      final String collectionPath =
          ProductRevenueFireStorePathConst.productRevenueCollection(
        shopId: shopId,
        productId: productId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      final List<Map<String, dynamic>?>? documentList =
          await iFireStoreDbCrudService.getAllDocuments(
              collectionPath: collectionPath, queryParameters: queryParameters);

      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | getAllProductRevenues | documentList Type: ${documentList.runtimeType} documentList all productRevenues: ${documentList.toString()} ');

      // parse data
      if (documentList != null) {
        final List<ProductRevenueEntity> productRevenues = documentList
            .map((data) =>
                data == null ? null : ProductRevenueEntity.fromJson(data))
            .whereType<ProductRevenueEntity>()
            .toList();

        debugPrint(
            'ProductRevenueServiceFireStoreDataSourceImpl | getAllProductRevenues | all productRevenues: $productRevenues.toList().toString()} ');

        return productRevenues;
      }

      return [];
    } catch (e) {
      debugPrint(
          'ProductRevenueServiceFireStoreDataSourceImpl | getAllProductRevenues | Error getting all productRevenues: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'date',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
