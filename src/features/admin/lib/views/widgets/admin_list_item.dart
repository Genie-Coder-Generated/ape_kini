import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class AdminListItem extends StatelessWidget {
  const AdminListItem({
    super.key,
    required this.admin,
  });

  final AdminEntity admin;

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
              .read<AdminSelectionCubit>()
              .selectAdmin(adminEntity: admin),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: admin.imgUrl),
          title: Text(
            admin.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            admin.phone ?? 'Phone',
            style: AppTextStyles.subtitle,
          ),
        ),
      ),
    );
  }
}
