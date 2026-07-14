import 'package:equatable/equatable.dart';

class SalaryDeleteData extends Equatable {
  final String salaryId;

  final String shopId;
  final String staffId;
  final String? imgUrl;

  const SalaryDeleteData(
      {required this.salaryId,
      required this.shopId,
      required this.staffId,
      this.imgUrl});

  @override
  List<Object?> get props => [salaryId, shopId, staffId, imgUrl];
}
