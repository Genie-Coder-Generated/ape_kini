class NotificationFireStorePathConst {
  static String notificationCollection({
    required String userId,
  }) =>
      'users/$userId/notifications';

  static String notificationById(
          {required String userId, required String notificationId}) =>
      '${notificationCollection(
        userId: userId,
      )}/$notificationId';
}
