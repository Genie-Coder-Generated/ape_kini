import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product_category/constants/product_category_fire_store_path_const.dart';
import 'i_data_sources/i_product_category_service_fire_store_data_source.dart';

import '../../../domain/entities/product_category_entity.dart';
import '../../models/product_category_model.dart';

class ProductCategoryServiceFireStoreDataSourceImpl
    implements IProductCategoryServiceFireStoreDataSource {
  ProductCategoryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveProductCategory({
    required ProductCategoryModel productCategory,
    required String shopCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductCategoryFireStorePathConst.productCategoryCollection(
        shopCategoryId: shopCategoryId,
      );

      final String? productCategoryId =
          await iFireStoreDbCrudService.saveDocument(
        data: productCategory.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ProductCategory Saved Successfully',
      );
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | saveProductCategory | productCategoryId: $productCategoryId');

      if (productCategoryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ProductCategoryModel(id: productCategoryId).toJson(),
          collectionPath: collectionPath,
          id: productCategoryId,
        );
        return productCategoryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | saveProductCategory | Error saving ProductCategory: $e');
      return null;
    }
  }

  @override
  Future<bool> updateProductCategory({
    required ProductCategoryModel productCategory,
    required String shopCategoryId,
  }) async {
    try {
      final String? productCategoryId = productCategory.id;

      if (productCategoryId != null) {
        final String collectionPath =
            ProductCategoryFireStorePathConst.productCategoryCollection(
          shopCategoryId: shopCategoryId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: productCategory.toJson(),
          collectionPath: collectionPath,
          id: productCategoryId,
          successTxt: 'ProductCategory updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | updateProductCategory | Error updating ProductCategory: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteProductCategory({
    required String productCategoryId,
    required String shopCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductCategoryFireStorePathConst.productCategoryCollection(
        shopCategoryId: shopCategoryId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: productCategoryId,
        successTxt: 'ProductCategory deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | deleteProductCategory | Error deleting ProductCategory: $e');
      return false;
    }
  }

  @override
  Future<ProductCategoryEntity?> getProductCategory({
    required String productCategoryId,
    required String shopCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductCategoryFireStorePathConst.productCategoryById(
        productCategoryId: productCategoryId,
        shopCategoryId: shopCategoryId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: productCategoryId);

      return json != null ? ProductCategoryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | getProductCategory | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ProductCategoryEntity>>? getStreamAllProductCategories({
    required String shopCategoryId,
  }) {
    try {
      final String collectionPath =
          ProductCategoryFireStorePathConst.productCategoryCollection(
        shopCategoryId: shopCategoryId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => ProductCategoryModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ProductCategoryServiceFireStoreDataSourceImpl | getStreamAllProductCategories | error: $e');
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
