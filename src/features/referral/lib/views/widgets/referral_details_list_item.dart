import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class ReferralDetailsListItem extends StatelessWidget {
  const ReferralDetailsListItem({
    super.key,
    required this.referral,
  });

  final ReferralEntity referral;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<ReferralSelectionCubit>()
          .selectReferral(referralEntity: referral),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      referral.referralCode ?? 'Referral Code',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      referral.status?.name ?? 'Status',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                referral.rewardAmount?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
