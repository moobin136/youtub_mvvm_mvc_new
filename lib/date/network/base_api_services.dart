abstract class BaseApiServices {
  Future<void> getApi(String url);

  Future<void> postApi(dynamic data, String url);
}
