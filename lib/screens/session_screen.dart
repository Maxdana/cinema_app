import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_state.dart';
import '../models/movie.dart';

class SessionScreen extends StatefulWidget {
  final String sessionId;

  const SessionScreen({super.key, required this.sessionId});

  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  List<String> selectedSeats = [];

  @override
  Widget build(BuildContext context) {
    final session = sessions.firstWhere(
      (session) => session.id == widget.sessionId,
    );

    final movie = movies.firstWhere((movie) => movie.id == session.movieId);

    return Scaffold(
      appBar: AppBar(title: const Text('Сеанс')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.title, style: const TextStyle(fontSize: 22)),
            Text('Дата: ${session.date}'),
            Text('Час: ${session.time}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final result = await context.push<List<String>>(
                  '/movies/${movie.id}/session/${session.id}/seats?date=${session.date}',
                );

                if (result != null && mounted) {
                  setState(() {
                    selectedSeats = result;
                  });
                }
              },
              child: const Text('Обрати місця'),
            ),
            const SizedBox(height: 16),
            for (final seat in selectedSeats)
              Text('Ряд ${seat.split('-')[0]}, місце ${seat.split('-')[1]}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: selectedSeats.isEmpty || !appState.isLoggedIn
                  ? null
                  : () {
                      appState.buyTicket(session.id, selectedSeats);

                      setState(() {
                        selectedSeats = [];
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Квитки придбано!')),
                      );
                    },
              child: const Text('Купити квитки'),
            ),
          ],
        ),
      ),
    );
  }
}
