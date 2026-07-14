class SystemAnnouncementFireStorePathConst {
  static String systemAnnouncementCollection = 'system_announcements';

  static String systemAnnouncementById(
          {required String systemAnnouncementId}) =>
      '$systemAnnouncementCollection/$systemAnnouncementId';
}
