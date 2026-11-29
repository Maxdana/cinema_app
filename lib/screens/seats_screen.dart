import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SeatsScreen extends StatefulWidget {
  const SeatsScreen({super.key});

  @override
  State<SeatsScreen> createState() => _SeatsScreenState();
}

class _SeatsScreenState extends State<SeatsScreen> {
  final List<String> selectedSeats = [];

  @override
  Widget build(BuildContext context) {
    return PopScope<List<String>>(
      canPop: selectedSeats.isEmpty,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final leave = await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Скасувати вибір?'),
            content: const Text('Обрані місця не буде збережено. Вийти?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Залишитися'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Вийти'),
              ),
            ],
          ),
        );

        if (leave == true && context.mounted) {
          context.pop();
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Вибір місць')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 300,
                padding: const EdgeInsets.all(12),
                color: Colors.grey.shade300,
                child: const Center(child: Text('ЕКРАН')),
              ),
              const SizedBox(height: 24),
              for (int row = 1; row <= 4; row++)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('$row ряд'),
                    const SizedBox(width: 8),
                    for (int seat = 1; seat <= 5; seat++)
                      Padding(
                        padding: const EdgeInsets.all(4),
                        child: ChoiceChip(
                          label: Text('$seat'),
                          selected: selectedSeats.contains('$row-$seat'),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedSeats.add('$row-$seat');
                              } else {
                                selectedSeats.remove('$row-$seat');
                              }
                            });
                          },
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 24),
              Text('Обрано місць: ${selectedSeats.length}'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: selectedSeats.isEmpty
                    ? null
                    : () => context.pop(selectedSeats),
                child: const Text('Підтвердити вибір'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
