import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/post_bloc.dart';
import '../../bloc/post_event.dart';
import '../../bloc/post_state.dart';
import '../widgets/post_card.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Posts")),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state is PostLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is PostLoaded) {
            return ListView.builder(
              itemCount: state.posts.length,
              itemBuilder: (context, index) {
                final post = state.posts[index];
                return PostCard(
                  title: post['title'],
                  body: post['body'],
                );
              },
            );
          } else if (state is PostError) {
            return Center(child: Text("Error: ${state.message}"));
          }
          return Center(
            child: ElevatedButton(
              onPressed: () {
                context.read<PostBloc>().add(FetchPosts());
              },
              child: const Text("Load Posts"),
            ),
          );
        },
      ),
    );
  }
}
