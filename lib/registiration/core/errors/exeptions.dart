
import 'package:dio/dio.dart';

import 'error_model.dart';

class ServerEcxeption implements Exception {

  final ErrorModel errorModel;

  ServerEcxeption({required this.errorModel});

}
void handleDioExceptions(DioException e){
  switch(e.type) {
    case DioExceptionType.connectionTimeout:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.sendTimeout:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.receiveTimeout:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.badCertificate:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.cancel:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.connectionError:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.unknown:
// TODO: Handle this case.
      throw ServerEcxeption(errorModel: ErrorModel.fromJson(e.response!.data));
    case DioExceptionType.badResponse:
// TODO: Handle this case.
      switch (e.response?.statusCode) {
        case 400:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));

        case 403:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));

        case 404:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));

        case 409:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));

        case 422:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));

        case 504:
          throw ServerEcxeption(
              errorModel: ErrorModel.fromJson(e.response!.data));
      }
  }
}

