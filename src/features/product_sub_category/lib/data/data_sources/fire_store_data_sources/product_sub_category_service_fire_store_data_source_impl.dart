import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product_sub_category/constants/product_sub_category_fire_store_path_const.dart';
import 'i_data_sources/i_product_sub_category_service_fire_store_data_source.dart';

import '../../../domain/entities/product_sub_category_entity.dart';
import '../../models/product_sub_category_model.dart';

class ProductSubCategoryServiceFireStoreDataSourceImpl
    implements IProductSubCategoryServiceFireStoreDataSource {
  ProductSubCategoryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveProductSubCategory({
    required ProductSubCategoryModel productSubCategory,
    required String shopCategoryId,
    required String productCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductSubCategoryFireStorePathConst.productSubCategoryCollection(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      final String? productSubCategoryId =
          await iFireStoreDbCrudService.saveDocument(
        data: productSubCategory.toJson(),
        collectionPath: collectionPath,
        successTxt: 'ProductSubCategory Saved Successfully',
      );
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | saveProductSubCategory | productSubCategoryId: $productSubCategoryId');

      if (productSubCategoryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: ProductSubCategoryModel(id: productSubCategoryId).toJson(),
          collectionPath: collectionPath,
          id: productSubCategoryId,
        );
        return productSubCategoryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | saveProductSubCategory | Error saving ProductSubCategory: $e');
      return null;
    }
  }

  @override
  Future<bool> updateProductSubCategory({
    required ProductSubCategoryModel productSubCategory,
    required String shopCategoryId,
    required String productCategoryId,
  }) async {
    try {
      final String? productSubCategoryId = productSubCategory.id;

      if (productSubCategoryId != null) {
        final String collectionPath =
            ProductSubCategoryFireStorePathConst.productSubCategoryCollection(
          shopCategoryId: shopCategoryId,
          productCategoryId: productCategoryId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: productSubCategory.toJson(),
          collectionPath: collectionPath,
          id: productSubCategoryId,
          successTxt: 'ProductSubCategory updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | updateProductSubCategory | Error updating ProductSubCategory: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteProductSubCategory({
    required String productSubCategoryId,
    required String shopCategoryId,
    required String productCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductSubCategoryFireStorePathConst.productSubCategoryCollection(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: productSubCategoryId,
        successTxt: 'ProductSubCategory deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | deleteProductSubCategory | Error deleting ProductSubCategory: $e');
      return false;
    }
  }

  @override
  Future<ProductSubCategoryEntity?> getProductSubCategory({
    required String productSubCategoryId,
    required String shopCategoryId,
    required String productCategoryId,
  }) async {
    try {
      final String collectionPath =
          ProductSubCategoryFireStorePathConst.productSubCategoryById(
        productSubCategoryId: productSubCategoryId,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: productSubCategoryId);

      return json != null ? ProductSubCategoryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | getProductSubCategory | error: $e');
      return null;
    }
  }

  @override
  Stream<List<ProductSubCategoryEntity>>? getStreamAllProductSubCategories({
    required String shopCategoryId,
    required String productCategoryId,
  }) {
    try {
      final String collectionPath =
          ProductSubCategoryFireStorePathConst.productSubCategoryCollection(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => ProductSubCategoryModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'ProductSubCategoryServiceFireStoreDataSourceImpl | getStreamAllProductSubCategories | error: $e');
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
