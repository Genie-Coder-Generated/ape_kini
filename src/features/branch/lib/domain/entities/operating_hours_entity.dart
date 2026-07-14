import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:branch/branch.dart';

// Auto generate Branch entity from json and to json
part 'operating_hours_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OperatingHoursEntity extends Equatable {
  // todo! create your required fields

  final String? day;

  final String? openTime;

  final String? closeTime;

  @JsonKey(defaultValue: true)
  final bool? isClosed;

  const OperatingHoursEntity({
    this.day,
    this.openTime,
    this.closeTime,
    this.isClosed,
  });

  OperatingHoursEntity copyWith({
    String? day,
    String? openTime,
    String? closeTime,
    bool? isClosed,
  }) {
    return OperatingHoursEntity(
      day: day ?? this.day,
      openTime: openTime ?? this.openTime,
      closeTime: closeTime ?? this.closeTime,
      isClosed: isClosed ?? this.isClosed,
    );
  }

  factory OperatingHoursEntity.fromJson(Map<String, dynamic> json) =>
      _$OperatingHoursEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OperatingHoursEntityToJson(this);

  @override
  List<Object?> get props => [
        day,
        openTime,
        closeTime,
        isClosed,
      ];
}
