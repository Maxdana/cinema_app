import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';

class MovieScreen extends StatelessWidget {
  final String movieId;
  final String date;

  const MovieScreen({super.key, required this.movieId, required this.date});

  @override
  Widget build(BuildContext context) {
    final movie = movies.firstWhere((movie) => movie.id == movieId);

    final movieSessions = sessions.where(
      (session) => session.movieId == movieId && session.date == date,
    );

    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Рік: ${movie.year}'),
          Text(movie.description),
          const SizedBox(height: 20),
          Text('Сеанси на $date'),
          ...movieSessions.map((session) {
            return ListTile(
              title: Text(session.time),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                context.go('/movies/$movieId/session/${session.id}?date=$date');
              },
            );
          }),
        ],
      ),
    );
  }
}
