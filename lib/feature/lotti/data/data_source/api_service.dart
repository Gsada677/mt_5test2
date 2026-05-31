import 'package:dio/dio.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';
import 'package:test_aplication/feature/lotti/domain/LottiModel.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(baseUrl: 'https://jsonplaceholder.typicode.com'),
  );

  ApiService() {
    _dio.interceptors.add(TalkerDioLogger());
  }

  Future<List<Lottimodel>> getList() async {
    final response = await _dio.get<List<dynamic>>('/users');

    return response.data
            ?.map((user) => Lottimodel.fromJson(user as Map<String, dynamic>))
            .toList() ??
        [];
  }
}
