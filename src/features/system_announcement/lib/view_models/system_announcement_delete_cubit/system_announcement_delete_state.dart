part of 'system_announcement_delete_cubit.dart';

class SystemAnnouncementDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const SystemAnnouncementDeleteState(
      {this.formStatus = const InitialFormState()});

  SystemAnnouncementDeleteState copyWith({FormSubmissionState? formStatus}) =>
      SystemAnnouncementDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
