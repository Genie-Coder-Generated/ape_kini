import 'package:flutter/material.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/views/widgets/referral_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class ReferralDetailsListBuilder extends StatelessWidget {
  const ReferralDetailsListBuilder({super.key, required this.referrals});

  final List<ReferralEntity> referrals;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<ReferralEntity>(
      child: Column(
        children: referrals
            .map((ReferralEntity referral) =>
                ReferralDetailsListItem(referral: referral))
            .toList(),
      ),
    );
  }
}
