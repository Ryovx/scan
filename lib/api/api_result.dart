import 'dart:typed_data';

enum ApiStatus {
  ok(0),
  notRecognised(1),
  permissionDenied(2),
  noCamera(3),
  cancelled(4),
  busy(5),
  badRequest(6);

  const ApiStatus(this.code);

  final int code;

  static ApiStatus fromCode(int code) =>
      ApiStatus.values.firstWhere((status) => status.code == code, orElse: () => ApiStatus.badRequest);
}

class ApiResult {
  const ApiResult({
    required this.status,
    this.text,
    this.format,
    this.png,
    this.message,
  });

  const ApiResult.ok({required String this.text, required String this.format})
      : status = ApiStatus.ok,
        png = null,
        message = null;

  const ApiResult.image({required Uint8List this.png})
      : status = ApiStatus.ok,
        text = null,
        format = 'png',
        message = null;

  const ApiResult.failure(ApiStatus this.status, [this.message])
      : text = null,
        format = null,
        png = null;

  final ApiStatus status;
  final String? text;
  final String? format;
  final Uint8List? png;
  final String? message;

  bool get isOk => status == ApiStatus.ok;
}
