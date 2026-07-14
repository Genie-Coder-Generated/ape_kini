import 'package:equatable/equatable.dart';

class CommissionRuleDeleteData extends Equatable {
  final String commissionRuleId;

  final String? imgUrl;

  const CommissionRuleDeleteData({required this.commissionRuleId, this.imgUrl});

  @override
  List<Object?> get props => [commissionRuleId, imgUrl];
}
