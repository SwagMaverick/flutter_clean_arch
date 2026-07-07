import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/network/api_client.dart';
import 'data/datasource/post_remote_datasource.dart';
import 'data/repository/post_repository_impl.dart';
import 'domain/usecase/get_posts_usecase.dart';
import 'presentation/bloc/post_bloc.dart';
import 'presentation/page/posts_page.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final apiClient = ApiClient();
    final remoteDataSource = PostRemoteDataSource(apiClient);
    final repository = PostRepositoryImpl(remoteDataSource);
    final useCase = GetPostsUseCase(repository);

    return BlocProvider(
      create: (_) => PostBloc(useCase),
      child: MaterialApp(
        title: 'Clean Architecture Posts',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
        home: const PostsPage(),
      ),
    );
  }
}
