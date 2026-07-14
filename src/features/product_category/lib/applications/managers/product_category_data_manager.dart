import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/constants/product_category_txt_const.dart';
import 'package:product_category/domain/usecases/delete_product_category.dart';
import 'package:product_category/domain/usecases/save_product_category.dart';
import 'package:product_category/domain/usecases/update_product_category.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ProductCategoryDataManager {
  final SaveProductCategory saveProductCategory;
  final UpdateProductCategory updateProductCategory;
  final DeleteProductCategory deleteProductCategory;

  ProductCategoryDataManager({
    required this.saveProductCategory,
    required this.updateProductCategory,
    required this.deleteProductCategory,
  });

  Future<String?> saveProductCategoryInfo({
    required ProductCategoryFormData productCategoryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveProductCategory(
      productCategoryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ProductCategoryTxtConst.productCategorySavedSuccessfully,
    );
  }

  Future<void> updateProductCategoryInfo({
    required ProductCategoryFormData productCategoryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateProductCategory(
      productCategoryFormData,
    );

    eitherResponse.handleReport(
      successMsg: ProductCategoryTxtConst.productCategoryUpdatedSuccessfully,
    );
  }

  Future<void> deleteProductCategoryInfo({
    required ProductCategoryDeleteData productCategoryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteProductCategory(
      productCategoryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ProductCategoryTxtConst.productCategoryDeletedSuccessfully,
    );
  }
}
