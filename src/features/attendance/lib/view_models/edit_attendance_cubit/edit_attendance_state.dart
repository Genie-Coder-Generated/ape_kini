part of 'edit_attendance_cubit.dart';

class EditAttendanceState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? attendanceId;
  final String? shopId;

  const EditAttendanceState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.attendanceId,
    this.shopId,
  });

  EditAttendanceState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? attendanceId,
    String? shopId,
  }) {
    return EditAttendanceState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      attendanceId: attendanceId ?? this.attendanceId,
      shopId: shopId ?? this.shopId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        attendanceId,
        shopId,
      ];
}
