import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:document/constants/document_txt_const.dart';

import 'document_details_app_bar_action_list.dart';

class DocumentDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const DocumentDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: DocumentTxtConst.documentDetails,
      actions: documentDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
