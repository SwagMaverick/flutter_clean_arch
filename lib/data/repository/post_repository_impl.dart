import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../domain/failure/failure.dart';
import '../../domain/model/post.dart';
import '../../domain/repository/post_repository.dart';
import '../datasource/post_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  PostRepositoryImpl(this._remoteDataSource);

  final PostRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, List<Post>>> getPosts() async {
    try {
      final response = await _remoteDataSource.getPosts();
      final posts = response.map((postDto) => Post(
            userId: postDto.userId,
            id: postDto.id,
            title: postDto.title,
            body: postDto.body,
          )).toList();
      return right(posts);
    } on DioException catch (error) {
      return left(Failure(error.message ?? 'Something went wrong'));
    }
  }
}
