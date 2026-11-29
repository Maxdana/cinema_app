import 'package:flutter/material.dart';

import '../app_state.dart';
import '../models/movie.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Мої квитки')),
      body: ListenableBuilder(
        listenable: appState,
        builder: (context, child) {
          final tickets = appState.tickets
              .where((ticket) => ticket.userName == appState.name)
              .toList();

          if (tickets.isEmpty) {
            return const Center(child: Text('У вас поки немає квитків'));
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              for (final ticket in tickets)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movies
                              .firstWhere(
                                (movie) =>
                                    movie.id ==
                                    sessions
                                        .firstWhere(
                                          (session) =>
                                              session.id == ticket.sessionId,
                                        )
                                        .movieId,
                              )
                              .title,
                          style: const TextStyle(fontSize: 20),
                        ),
                        Text(
                          'Дата: ${sessions.firstWhere((session) => session.id == ticket.sessionId).date}',
                        ),
                        Text(
                          'Час: ${sessions.firstWhere((session) => session.id == ticket.sessionId).time}',
                        ),
                        Text('Покупець: ${ticket.userName}'),
                        const Divider(),
                        for (final seat in ticket.seats)
                          Text(
                            'Ряд ${seat.split('-')[0]}, місце ${seat.split('-')[1]}',
                          ),
                      ],
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
