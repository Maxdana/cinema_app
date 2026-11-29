import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/movie.dart';

class MoviesScreen extends StatelessWidget {
  final String date;

  const MoviesScreen({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    final availableMovies = movies
        .where(
          (movie) => sessions.any(
            (session) => session.movieId == movie.id && session.date == date,
          ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Афіша')),
      body: Column(
        children: [
          DropdownButton<String>(
            value: date,
            items: const [
              DropdownMenuItem(
                value: '2026-12-24',
                child: Text('24 грудня 2026'),
              ),
              DropdownMenuItem(
                value: '2026-12-25',
                child: Text('25 грудня 2026'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                context.go('/movies?date=$value');
              }
            },
          ),
          Expanded(
            child: ListView(
              children: availableMovies.map((movie) {
                return ListTile(
                  leading: const Icon(Icons.movie),
                  title: Text(movie.title),
                  subtitle: Text('${movie.year}'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    context.go('/movies/${movie.id}?date=$date');
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
