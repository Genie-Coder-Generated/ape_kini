import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class UserListItem extends StatelessWidget {
  const UserListItem({
    super.key,
    required this.user,
  });

  final UserEntity user;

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
          onTap: () =>
              context.read<UserSelectionCubit>().selectUser(userEntity: user),
          contentPadding: const EdgeInsets.all(16.0),
          leading: AppCircleAvatar(imageSource: user.avatarUrl),
          title: Text(
            user.name ?? 'Name',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            user.email ?? 'Email',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            user.updatedAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
