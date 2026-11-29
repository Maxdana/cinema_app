import 'package:flutter/material.dart';

import '../models/movie.dart';

class SessionScreen extends StatelessWidget {
  final String sessionId;

  const SessionScreen({super.key, required this.sessionId});

  @override
  Widget build(BuildContext context) {
    final session = sessions.firstWhere((session) => session.id == sessionId);

    final movie = movies.firstWhere((movie) => movie.id == session.movieId);

    return Scaffold(
      appBar: AppBar(title: const Text('Сеанс')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.title),
            Text('Дата: ${session.date}'),
            Text('Час: ${session.time}'),
          ],
        ),
      ),
    );
  }
}
