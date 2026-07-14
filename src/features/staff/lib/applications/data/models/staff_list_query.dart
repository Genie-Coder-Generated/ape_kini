import 'package:equatable/equatable.dart';

class StaffListQuery extends Equatable {
  final String? shopId;

  const StaffListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
