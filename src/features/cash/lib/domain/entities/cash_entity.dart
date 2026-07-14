import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:cash/cash.dart';

// Auto generate Cash entity from json and to json
part 'cash_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CashEntity extends Equatable {
  // todo! create your required fields

  final String? shopId;

  final String? id;

  final String? notes;

  @JsonKey(defaultValue: 0)
  final double? closingBalance;

  final DateTime? date;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  const CashEntity({
    this.shopId,
    this.id,
    this.notes,
    this.closingBalance,
    this.date,
    this.createdAt,
    this.updatedAt,
  });

  CashEntity copyWith({
    String? shopId,
    String? id,
    String? notes,
    double? closingBalance,
    DateTime? date,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CashEntity(
      shopId: shopId ?? this.shopId,
      id: id ?? this.id,
      notes: notes ?? this.notes,
      closingBalance: closingBalance ?? this.closingBalance,
      date: date ?? this.date,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory CashEntity.fromJson(Map<String, dynamic> json) =>
      _$CashEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CashEntityToJson(this);

  @override
  List<Object?> get props => [
        shopId,
        id,
        notes,
        closingBalance,
        date,
        createdAt,
        updatedAt,
      ];
}
