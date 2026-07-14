import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class AdminDetailsListItem extends StatelessWidget {
  const AdminDetailsListItem({
    super.key,
    required this.admin,
  });

  final AdminEntity admin;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<AdminSelectionCubit>().selectAdmin(adminEntity: admin),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: admin.imgUrl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      admin.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      admin.phone ?? 'Phone',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
