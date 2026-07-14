import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';
import 'package:product_sub_category/domain/usecases/delete_product_sub_category.dart';
import 'package:product_sub_category/domain/usecases/save_product_sub_category.dart';
import 'package:product_sub_category/domain/usecases/update_product_sub_category.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ProductSubCategoryDataManager {
  final SaveProductSubCategory saveProductSubCategory;
  final UpdateProductSubCategory updateProductSubCategory;
  final DeleteProductSubCategory deleteProductSubCategory;

  ProductSubCategoryDataManager({
    required this.saveProductSubCategory,
    required this.updateProductSubCategory,
    required this.deleteProductSubCategory,
  });

  Future<String?> saveProductSubCategoryInfo({
    required ProductSubCategoryFormData productSubCategoryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse =
        await saveProductSubCategory(
      productSubCategoryFormData,
    );

    return eitherResponse.handleReport(
      successMsg:
          ProductSubCategoryTxtConst.productSubCategorySavedSuccessfully,
    );
  }

  Future<void> updateProductSubCategoryInfo({
    required ProductSubCategoryFormData productSubCategoryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await updateProductSubCategory(
      productSubCategoryFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          ProductSubCategoryTxtConst.productSubCategoryUpdatedSuccessfully,
    );
  }

  Future<void> deleteProductSubCategoryInfo({
    required ProductSubCategoryDeleteData productSubCategoryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await deleteProductSubCategory(
      productSubCategoryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          ProductSubCategoryTxtConst.productSubCategoryDeletedSuccessfully,
    );
  }
}
