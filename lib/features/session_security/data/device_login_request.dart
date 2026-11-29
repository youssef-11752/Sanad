class DeviceLoginRequest {
  const DeviceLoginRequest({
    required this.id,
    required this.userId,
    required this.deviceId,
    required this.deviceName,
    required this.expiresAt,
  });

  final String id;
  final String userId;
  final String deviceId;
  final String deviceName;
  final DateTime expiresAt;

  factory DeviceLoginRequest.fromMap(Map<String, dynamic> map) {
    final expiresAt = DateTime.tryParse(
      (map['expires_at'] ?? '').toString(),
    );
    if (expiresAt == null) {
      throw const FormatException('Login request has no valid expiry time');
    }

    return DeviceLoginRequest(
      id: map['id'].toString(),
      userId: map['user_id'].toString(),
      deviceId: map['requesting_device_id'].toString(),
      deviceName: (map['requesting_device_name'] ?? 'Unknown device').toString(),
      expiresAt: expiresAt.toLocal(),
    );
  }
}
