import 'package:json_annotation/json_annotation.dart';
import 'package:cash/domain/entities/cash_entity.dart';
// import 'package:cash/cash.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Cash entity from json and to json
part 'cash_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CashModel extends CashEntity {
  const CashModel({
    super.shopId,
    super.id,
    super.notes,
    super.closingBalance,
    super.date,
    super.createdAt,
    super.updatedAt,
  });

  factory CashModel.fromJson(Map<String, dynamic> json) =>
      _$CashModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CashModelToJson(this);
}
