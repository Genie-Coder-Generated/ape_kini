enum DocumentType {
  nationalId,
  drivingLicense,
  vehicleRegistration,
  insurance,
  passport,
  birthCertificate
}

extension DocumentTypeX on DocumentType {
  /// Returns raw string representation
  String get rawValue {
    switch (this) {
      case DocumentType.nationalId:
        return 'nationalId';
      case DocumentType.drivingLicense:
        return 'drivingLicense';
      case DocumentType.vehicleRegistration:
        return 'vehicleRegistration';
      case DocumentType.insurance:
        return 'insurance';
      case DocumentType.passport:
        return 'passport';
      case DocumentType.birthCertificate:
        return 'birthCertificate';
    }
  }

  /// Parse from string
  static DocumentType fromRaw(String value) {
    switch (value) {
      case 'nationalId':
        return DocumentType.nationalId;
      case 'drivingLicense':
        return DocumentType.drivingLicense;
      case 'vehicleRegistration':
        return DocumentType.vehicleRegistration;
      case 'insurance':
        return DocumentType.insurance;
      case 'passport':
        return DocumentType.passport;
      case 'birthCertificate':
        return DocumentType.birthCertificate;
      default:
        throw ArgumentError('Invalid DocumentType value: $value');
    }
  }

  /// Nullable safe parsing
  static DocumentType? tryFromRaw(String? value) {
    if (value == null) return null;

    try {
      return fromRaw(value);
    } catch (_) {
      return null;
    }
  }
}
