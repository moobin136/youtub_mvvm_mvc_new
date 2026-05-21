import 'package:youtub_mvvm_mvc/date/response/reponse.dart';

class ApiResponse<T> {
  String? message;
  T? data;
  Status? status;

  ApiResponse([this.status, this.data, this.message]);

  ApiResponse.loading() : status = Status.LOADING;

  ApiResponse.completed(this.data) : status = Status.COMPLETED;

  ApiResponse.error(this.message) : status = Status.ERROR;

  loading() {
    status = Status.LOADING;
  }

  @override
  String toString() {
    return 'Data : $data Message : $message Status : $status';
  }
}
