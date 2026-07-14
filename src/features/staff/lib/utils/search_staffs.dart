import 'package:staff/domain/entities/staff_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<StaffEntity> searchStaffs({
  required List<StaffEntity> allStaffs,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allStaffs;
  }

  return allStaffs.filter([
    (staff) => staff.id,
    (staff) => staff.userId,
    (staff) => staff.imgUrl,
    (staff) => staff.name,
    (staff) => staff.email,
    (staff) => staff.phone,
  ], query);
}
