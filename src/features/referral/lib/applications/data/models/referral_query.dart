import 'package:equatable/equatable.dart';

class ReferralQuery extends Equatable {
  final String? referralId;

  const ReferralQuery({
    this.referralId,
  });

  @override
  List<Object?> get props => [
        referralId,
      ];
}
