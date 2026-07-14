class SupportTicketFireStorePathConst {
  static String supportTicketCollection({
    required String userId,
  }) =>
      'users/$userId/support_tickets';

  static String supportTicketById(
          {required String userId, required String supportTicketId}) =>
      '${supportTicketCollection(
        userId: userId,
      )}/$supportTicketId';
}
