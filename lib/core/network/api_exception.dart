import 'package:dio/dio.dart';

class ApiErrorException implements Exception {
  final String message;
  final int? statusCode;

  ApiErrorException({required this.message, this.statusCode});

  factory ApiErrorException.fromDioError(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiErrorException(
          statusCode: 504,
          message: 'Превышено время ожидания',
        );
      case DioExceptionType.badResponse:
        return _parseErrorResponse(dioException.response);
      case DioExceptionType.cancel:
        return ApiErrorException(message: 'Запрос отменён');
      case DioExceptionType.connectionError:
        return ApiErrorException(
          statusCode: 0,
          message: 'Нет подключения к интернету',
        );
      default:
        return ApiErrorException(
          message: dioException.message ?? 'Неизвестная ошибка',
          statusCode: dioException.response?.statusCode,
        );
    }
  }

  factory ApiErrorException.fromResponse({
    required int statusCode,
    required dynamic response,
  }) {
    if (response != null && response is Map && response['message'] != null) {
      return ApiErrorException(
        message: response['message'],
        statusCode: statusCode,
      );
    }
    return _getErrorMessage(statusCode);
  }

  static ApiErrorException _parseErrorResponse(Response? response) {
    if (response == null) {
      return ApiErrorException(
        statusCode: 500,
        message: 'Пустой ответ сервера',
      );
    }
    return ApiErrorException.fromResponse(
      statusCode: response.statusCode ?? 500,
      response: response.data,
    );
  }

  static ApiErrorException _getErrorMessage(int statusCode) {
    switch (statusCode) {
      case 400:
        return ApiErrorException(
          statusCode: 400,
          message: 'Неверный запрос',
        );
      case 401:
        return ApiErrorException(
          statusCode: 401,
          message: 'Неавторизован',
        );
      case 403:
        return ApiErrorException(
          statusCode: 403,
          message: 'Доступ запрещён',
        );
      case 404:
        return ApiErrorException(
          statusCode: 404,
          message: 'Не найдено',
        );
      case 409:
        return ApiErrorException(
          statusCode: 409,
          message: 'Конфликт',
        );
      case 422:
        return ApiErrorException(
          statusCode: 422,
          message: 'Ошибка валидации',
        );
      case 500:
        return ApiErrorException(
          statusCode: 500,
          message: 'Внутренняя ошибка сервера',
        );
      case 503:
        return ApiErrorException(
          statusCode: 503,
          message: 'Сервис недоступен',
        );
      default:
        return ApiErrorException(
          statusCode: statusCode,
          message: 'Произошла ошибка $statusCode',
        );
    }
  }
}
