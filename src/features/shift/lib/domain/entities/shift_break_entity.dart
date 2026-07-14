import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shift/shift.dart';

// Auto generate Shift entity from json and to json
part 'shift_break_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShiftBreakEntity extends Equatable {
  // todo! create your required fields

  final String? reason;

  @JsonKey(defaultValue: 0)
  final int? duration;

  final DateTime? breakStart;

  final DateTime? breakEnd;

  const ShiftBreakEntity({
    this.reason,
    this.duration,
    this.breakStart,
    this.breakEnd,
  });

  ShiftBreakEntity copyWith({
    String? reason,
    int? duration,
    DateTime? breakStart,
    DateTime? breakEnd,
  }) {
    return ShiftBreakEntity(
      reason: reason ?? this.reason,
      duration: duration ?? this.duration,
      breakStart: breakStart ?? this.breakStart,
      breakEnd: breakEnd ?? this.breakEnd,
    );
  }

  factory ShiftBreakEntity.fromJson(Map<String, dynamic> json) =>
      _$ShiftBreakEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShiftBreakEntityToJson(this);

  @override
  List<Object?> get props => [
        reason,
        duration,
        breakStart,
        breakEnd,
      ];
}
