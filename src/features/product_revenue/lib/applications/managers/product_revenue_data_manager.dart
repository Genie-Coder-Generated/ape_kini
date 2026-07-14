import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/constants/product_revenue_txt_const.dart';
import 'package:product_revenue/domain/usecases/delete_product_revenue.dart';
import 'package:product_revenue/domain/usecases/save_product_revenue.dart';
import 'package:product_revenue/domain/usecases/update_product_revenue.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class ProductRevenueDataManager {
  final SaveProductRevenue saveProductRevenue;
  final UpdateProductRevenue updateProductRevenue;
  final DeleteProductRevenue deleteProductRevenue;

  ProductRevenueDataManager({
    required this.saveProductRevenue,
    required this.updateProductRevenue,
    required this.deleteProductRevenue,
  });

  Future<String?> saveProductRevenueInfo({
    required ProductRevenueFormData productRevenueFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveProductRevenue(
      productRevenueFormData,
    );

    return eitherResponse.handleReport(
      successMsg: ProductRevenueTxtConst.productRevenueSavedSuccessfully,
    );
  }

  Future<void> updateProductRevenueInfo({
    required ProductRevenueFormData productRevenueFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateProductRevenue(
      productRevenueFormData,
    );

    eitherResponse.handleReport(
      successMsg: ProductRevenueTxtConst.productRevenueUpdatedSuccessfully,
    );
  }

  Future<void> deleteProductRevenueInfo({
    required ProductRevenueDeleteData productRevenueDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteProductRevenue(
      productRevenueDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: ProductRevenueTxtConst.productRevenueDeletedSuccessfully,
    );
  }
}
