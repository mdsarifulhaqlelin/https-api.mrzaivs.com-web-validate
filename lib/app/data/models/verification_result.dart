class VerificationResult {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  VerificationResult({
    required this.success,
    required this.message,
    this.data,
  });

  factory VerificationResult.fromJson(Map<String, dynamic> json) => VerificationResult(
    success: json['success'] ?? false,
    message: json['message'] ?? '',
    data: json['data'],
  );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data,
  };
}
