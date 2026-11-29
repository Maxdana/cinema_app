class Movie {
  final String id;
  final String title;
  final int year;
  final String description;

  Movie(this.id, this.title, this.year, this.description);
}

class Session {
  final String id;
  final String movieId;
  final String date;
  final String time;

  Session(this.id, this.movieId, this.date, this.time);
}

final movies = [
  Movie(
    '1',
    'Тіні забутих предків',
    1964,
    'Глибока карпатська драма та візуальна поезія.',
  ),
  Movie(
    '2',
    'Вечори на хуторі біля Диканьки',
    1961,
    'Різдвяна містика та полтавський колорит.',
  ),
  Movie(
    '3',
    'За двома зайцями',
    1961,
    'Іскрометна київська комедія про авантюризм і міщанство.',
  ),
];

final sessions = [
  Session('1', '1', '2026-12-24', '10:00'),
  Session('2', '1', '2026-12-24', '16:00'),
  Session('3', '2', '2026-12-24', '12:00'),
  Session('4', '2', '2026-12-24', '18:00'),
  Session('5', '3', '2026-12-24', '14:00'),
  Session('6', '3', '2026-12-24', '20:00'),
  Session('7', '1', '2026-12-25', '12:00'),
  Session('8', '1', '2026-12-25', '18:00'),
  Session('9', '2', '2026-12-25', '14:00'),
  Session('10', '2', '2026-12-25', '20:00'),
  Session('11', '3', '2026-12-25', '10:00'),
  Session('12', '3', '2026-12-25', '16:00'),
];
