import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class RiderListItem extends StatelessWidget {
  const RiderListItem({
    super.key,
    required this.rider,
  });

  final RiderEntity rider;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<RiderSelectionCubit>()
              .selectRider(riderEntity: rider),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: rider.imgUrl),
          title: Text(
            rider.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            rider.phone ?? 'Phone',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
