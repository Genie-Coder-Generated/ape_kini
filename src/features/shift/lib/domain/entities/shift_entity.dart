import 'package:shift/data/enums/shift_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shift/shift.dart';

// Auto generate Shift entity from json and to json
part 'shift_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShiftEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? zone;

  @JsonKey(defaultValue: 0)
  final int? totalDeliveries;

  @JsonKey(defaultValue: 0)
  final double? totalEarnings;

  @JsonKey(defaultValue: 0)
  final double? totalHours;

  final DateTime? shiftDate;

  final DateTime? startTime;

  final DateTime? endTime;

  final DateTime? createdAt;

  final ShiftStatus? status;

  const ShiftEntity({
    this.id,
    this.zone,
    this.totalDeliveries,
    this.totalEarnings,
    this.totalHours,
    this.shiftDate,
    this.startTime,
    this.endTime,
    this.createdAt,
    this.status,
  });

  ShiftEntity copyWith({
    String? id,
    String? zone,
    int? totalDeliveries,
    double? totalEarnings,
    double? totalHours,
    DateTime? shiftDate,
    DateTime? startTime,
    DateTime? endTime,
    DateTime? createdAt,
    ShiftStatus? status,
  }) {
    return ShiftEntity(
      id: id ?? this.id,
      zone: zone ?? this.zone,
      totalDeliveries: totalDeliveries ?? this.totalDeliveries,
      totalEarnings: totalEarnings ?? this.totalEarnings,
      totalHours: totalHours ?? this.totalHours,
      shiftDate: shiftDate ?? this.shiftDate,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }

  factory ShiftEntity.fromJson(Map<String, dynamic> json) =>
      _$ShiftEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShiftEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        zone,
        totalDeliveries,
        totalEarnings,
        totalHours,
        shiftDate,
        startTime,
        endTime,
        createdAt,
        status,
      ];
}
