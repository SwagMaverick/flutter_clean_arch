import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/usecase/get_posts_usecase.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  PostBloc(this._getPostsUseCase) : super(const PostState.initial()) {
    on<PostEvent>((event, emit) async {
      await event.map(
        fetchPosts: (_) async {
          emit(const PostState.loading());
          final result = await _getPostsUseCase();
          result.fold(
            (failure) => emit(PostState.error(failure.message)),
            (posts) => emit(PostState.loaded(posts)),
          );
        },
      );
    });
  }

  final GetPostsUseCase _getPostsUseCase;
}
