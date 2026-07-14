import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/constants/revenue_txt_const.dart';
import 'package:revenue/domain/usecases/delete_revenue.dart';
import 'package:revenue/domain/usecases/save_revenue.dart';
import 'package:revenue/domain/usecases/update_revenue.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class RevenueDataManager {
  final SaveRevenue saveRevenue;
  final UpdateRevenue updateRevenue;
  final DeleteRevenue deleteRevenue;

  RevenueDataManager({
    required this.saveRevenue,
    required this.updateRevenue,
    required this.deleteRevenue,
  });

  Future<String?> saveRevenueInfo({
    required RevenueFormData revenueFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveRevenue(
      revenueFormData,
    );

    return eitherResponse.handleReport(
      successMsg: RevenueTxtConst.revenueSavedSuccessfully,
    );
  }

  Future<void> updateRevenueInfo({
    required RevenueFormData revenueFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateRevenue(
      revenueFormData,
    );

    eitherResponse.handleReport(
      successMsg: RevenueTxtConst.revenueUpdatedSuccessfully,
    );
  }

  Future<void> deleteRevenueInfo({
    required RevenueDeleteData revenueDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteRevenue(
      revenueDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: RevenueTxtConst.revenueDeletedSuccessfully,
    );
  }
}
