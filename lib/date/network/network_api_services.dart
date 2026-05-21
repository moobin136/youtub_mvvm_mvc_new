import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:youtub_mvvm_mvc/export.dart';

class NetworkApiServices extends BaseApiServices {
  @override
  Future<void> getApi(String url) async {
    if (kDebugMode) {
      print(url);
    }
    dynamic responseJason;
    final Uri uri = Uri.parse(url);

    try {
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      responseJason = requestResponse(response);
    } on SocketException {
      throw InternetException();
    } on RequestTimeOutException {
      throw RequestTimeOutException();
    }
    return responseJason;
  }

  dynamic requestResponse(http.Response response) {
    final statusCode = response.statusCode;
    if (statusCode == 200) {
      dynamic responseDecode = jsonDecode(response.body);
      return responseDecode;
    } else if (statusCode == 400) {
      throw InvalidUrlException();
    } else {
      throw FetchDataException('FetchDataException${response.statusCode}');
    }
  }

  @override
  Future<void> postApi(dynamic data, String url) async {
    if (kDebugMode) {
      print(url);
      print(data);
    }
    dynamic responseJason;
    final Uri uri = Uri.parse(url);

    try {
      final response = await http
          .post(uri, body: jsonEncode(data))
          .timeout(const Duration(seconds: 10));
      responseJason = requestResponse(response);
    } on SocketException {
      throw InternetException();
    } on RequestTimeOutException {
      throw RequestTimeOutException();
    }
    return responseJason;
  }
}
