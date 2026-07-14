import 'package:equatable/equatable.dart';

class AttendanceListQuery extends Equatable {
  final String? shopId;

  const AttendanceListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
