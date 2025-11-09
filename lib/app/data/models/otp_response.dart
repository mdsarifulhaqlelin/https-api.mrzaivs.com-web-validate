class OtpResponse {
  final bool success;
  final String message;
  final String? token;
  final String? applicationId;
  final String? uin;
  final String? un;

  OtpResponse({
    required this.success,
    required this.message,
    this.token,
    this.applicationId,
    this.uin,
    this.un,
  });

  factory OtpResponse.fromJson(Map<String, dynamic> json) {
    return OtpResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      token: json['token'],
      applicationId: json['applicationId'],
      uin: json['uin'],
      un: json['un'],
    );
  }

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'token': token,
    'applicationId': applicationId,
    'uin': uin,
    'un': un,
  };
}