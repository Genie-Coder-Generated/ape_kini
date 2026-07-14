import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/constants/product_txt_const.dart';
import 'package:product/domain/usecases/delete_product.dart';
import 'package:product/domain/usecases/save_product.dart';
import 'package:product/domain/usecases/update_product.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ProductDataManager {
  final SaveProduct saveProduct;
  final UpdateProduct updateProduct;
  final DeleteProduct deleteProduct;

  ProductDataManager({
    required this.saveProduct,
    required this.updateProduct,
    required this.deleteProduct,
  });

  Future<String?> saveProductInfo({
    required ProductFormData productFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveProduct(
      productFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ProductTxtConst.productSavedSuccessfully,
    );
  }

  Future<void> updateProductInfo({
    required ProductFormData productFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateProduct(
      productFormData,
    );

    eitherResponse.handleReport(
      successMsg: ProductTxtConst.productUpdatedSuccessfully,
    );
  }

  Future<void> deleteProductInfo({
    required ProductDeleteData productDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteProduct(
      productDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ProductTxtConst.productDeletedSuccessfully,
    );
  }
}
