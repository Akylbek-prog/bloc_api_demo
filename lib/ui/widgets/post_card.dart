import 'package:flutter/material.dart';
import '../styles/app_styles.dart';
import '../dimensions/app_dimensions.dart';

class PostCard extends StatelessWidget {
  final String title;
  final String body;

  const PostCard({super.key, required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(AppDimensions.padding),
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppStyles.title),
            const SizedBox(height: AppDimensions.spacing),
            Text(body, style: AppStyles.body),
          ],
        ),
      ),
    );
  }
}
