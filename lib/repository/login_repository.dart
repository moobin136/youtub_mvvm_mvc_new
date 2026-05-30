import 'package:youtub_mvvm_mvc/export.dart';
import 'package:youtub_mvvm_mvc/res/app_url/app_url.dart';

class LoginRepository {
  final _networkApiServices = NetworkApiServices();

  Future<void> loginApi(dynamic data) async {
    final response = _networkApiServices.postApi(data, AppUrl.login);
  }
}
