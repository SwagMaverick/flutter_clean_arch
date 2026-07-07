import 'package:dartz/dartz.dart';

import '../failure/failure.dart';
import '../model/post.dart';

abstract class PostRepository {
  Future<Either<Failure, List<Post>>> getPosts();
}
