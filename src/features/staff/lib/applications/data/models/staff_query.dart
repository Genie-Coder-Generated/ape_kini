import 'package:equatable/equatable.dart';

class StaffQuery extends Equatable {
  final String? staffId;

  final String? shopId;

  const StaffQuery({
    this.staffId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        staffId,
        shopId,
      ];
}
