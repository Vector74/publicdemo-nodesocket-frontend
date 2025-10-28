class CallRequest {
  final String phone;

  CallRequest({required this.phone});

  // JSON-ból való létrehozás
  factory CallRequest.fromJson(Map<String, dynamic> json) {
    return CallRequest(
      phone: json['phone'],
    );
  }

  // JSON-ba konvertálás
  Map<String, dynamic> toJson() {
    return {
      'phone': phone,
    };
  }
}