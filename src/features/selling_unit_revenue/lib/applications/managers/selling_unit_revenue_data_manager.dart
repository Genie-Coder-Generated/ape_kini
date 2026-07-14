import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_txt_const.dart';
import 'package:selling_unit_revenue/domain/usecases/delete_selling_unit_revenue.dart';
import 'package:selling_unit_revenue/domain/usecases/save_selling_unit_revenue.dart';
import 'package:selling_unit_revenue/domain/usecases/update_selling_unit_revenue.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class SellingUnitRevenueDataManager {
  final SaveSellingUnitRevenue saveSellingUnitRevenue;
  final UpdateSellingUnitRevenue updateSellingUnitRevenue;
  final DeleteSellingUnitRevenue deleteSellingUnitRevenue;

  SellingUnitRevenueDataManager({
    required this.saveSellingUnitRevenue,
    required this.updateSellingUnitRevenue,
    required this.deleteSellingUnitRevenue,
  });

  Future<String?> saveSellingUnitRevenueInfo({
    required SellingUnitRevenueFormData sellingUnitRevenueFormData,
  }) async {
    final Either<IFailure, String> eitherResponse =
        await saveSellingUnitRevenue(
      sellingUnitRevenueFormData,
    );

    return eitherResponse.handleReport(
      successMsg:
          SellingUnitRevenueTxtConst.sellingUnitRevenueSavedSuccessfully,
    );
  }

  Future<void> updateSellingUnitRevenueInfo({
    required SellingUnitRevenueFormData sellingUnitRevenueFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await updateSellingUnitRevenue(
      sellingUnitRevenueFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          SellingUnitRevenueTxtConst.sellingUnitRevenueUpdatedSuccessfully,
    );
  }

  Future<void> deleteSellingUnitRevenueInfo({
    required SellingUnitRevenueDeleteData sellingUnitRevenueDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await deleteSellingUnitRevenue(
      sellingUnitRevenueDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          SellingUnitRevenueTxtConst.sellingUnitRevenueDeletedSuccessfully,
    );
  }
}
