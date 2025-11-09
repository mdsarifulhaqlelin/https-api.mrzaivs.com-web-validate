class ValidateResponse {
  final bool? success;
  final String? message;
  final String? token;
  final String? applicationId;
  final String? uin;
  final String? un;

  ValidateResponse({
    this.success,
    this.message,
    this.token,
    this.applicationId,
    this.uin,
    this.un,
  });

  factory ValidateResponse.fromJson(Map<String, dynamic> json) {
    return ValidateResponse(
      success: json['success'],
      message: json['message'],
      token: json['token'],
      applicationId: json['applicationId'],
      uin: json['uin'],
      un: json['un'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'token': token,
      'applicationId': applicationId,
      'uin': uin,
      'un': un,
    };
  }
}