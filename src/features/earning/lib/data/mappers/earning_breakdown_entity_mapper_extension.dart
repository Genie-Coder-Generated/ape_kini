import 'package:earning/data/models/earning_breakdown_model.dart';
import 'package:earning/domain/entities/earning_breakdown_entity.dart';

extension EarningBreakdownModelToEntity on EarningBreakdownModel {
  EarningBreakdownEntity toEntity() {
    return EarningBreakdownEntity(
        baseAmount: baseAmount,
        bonusAmount: bonusAmount,
        tipAmount: tipAmount,
        penaltyAmount: penaltyAmount,
        netAmount: netAmount);
  }
}

extension EarningBreakdownEntityToModel on EarningBreakdownEntity {
  EarningBreakdownModel toModel() {
    return EarningBreakdownModel(
        baseAmount: baseAmount,
        bonusAmount: bonusAmount,
        tipAmount: tipAmount,
        penaltyAmount: penaltyAmount,
        netAmount: netAmount);
  }
}
