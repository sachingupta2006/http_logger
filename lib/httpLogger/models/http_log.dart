import 'http_request.dart';
import 'http_response.dart';

class HttpLog {
  const HttpLog({required this.request, this.response});

  final HttpRequestLog request;
  final HttpResponseLog? response;

  String get method => request.method.toUpperCase();

  String get url => request.url;

  String get host => request.host;

  String get endpoint => request.endpoint;

  String get query => request.query;

  bool get hasResponse => response != null;

  bool get isPending => response == null;

  bool get isSuccess => response?.isSuccess ?? false;

  bool get isFailed =>
      response != null &&
      (response!.errorMessage != null || !response!.isSuccess);

  bool get isSlow => response?.isSlow ?? false;

  int get duration => response?.duration ?? 0;

  int get statusCode => response?.statusCode ?? 0;

  int get requestSize => request.sizeInBytes;

  int get responseSize => response?.sizeInBytes ?? 0;

  double get requestSizeKb => request.sizeInKb;

  double get responseSizeKb => response?.sizeInKb ?? 0;

  String get requestSizeLabel => request.sizeLabel;

  String get responseSizeLabel => response?.sizeLabel ?? '0 B';

  String get statusLabel =>
      response == null ? 'Pending' : response!.statusCode.toString();

  Map<String, dynamic> toMap() {
    return {
      "url": request.url,
      "method": request.method,
      "request": request.toMap(),
      "response": response?.toMap(),
    };
  }

  HttpLog copyWith({HttpRequestLog? request, HttpResponseLog? response}) {
    return HttpLog(
      request: request ?? this.request,
      response: response ?? this.response,
    );
  }
}
