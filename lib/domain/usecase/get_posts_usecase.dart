import 'package:dartz/dartz.dart';

import '../failure/failure.dart';
import '../model/post.dart';
import '../repository/post_repository.dart';

class GetPostsUseCase {
  const GetPostsUseCase(this._repository);

  final PostRepository _repository;

  Future<Either<Failure, List<Post>>> call() => _repository.getPosts();
}
