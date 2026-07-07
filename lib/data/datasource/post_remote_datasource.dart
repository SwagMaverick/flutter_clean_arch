import 'package:dio/dio.dart';

import '../../core/network/api_client.dart';
import '../dto/post_dto.dart';

class PostRemoteDataSource {
  PostRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<List<PostDto>> getPosts() async {
    try {
      final response = await _apiClient.dio.get<List<dynamic>>('/posts');
      if (response.data == null) {
        throw DioException(
          requestOptions: RequestOptions(path: '/posts'),
          error: 'No data received',
        );
      }
      return response.data!
          .map((dynamic item) => PostDto.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw DioException(
        requestOptions: error.requestOptions,
        response: error.response,
        type: error.type,
        error: error.message,
        stackTrace: error.stackTrace,
      );
    }
  }
}
