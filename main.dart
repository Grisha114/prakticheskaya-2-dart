void main() {
  List<String> students = [
    'Романовский Ярослав',
    'Цистан Григорий',
    'Коханенко Андрей',
    'Левин Максим',
    'Спиридонов Иван',
    'Молодкин Денис',
  ];

  List<String> subjects = [
    'Английский язык',
    'Разработка МП',
    'ASP.NET',
    'Физкультура',
  ];

  List<List<int>> grades = [
    [5, 5, 5, 5],
    [5, 5, 5, 5],
    [4, 3, 4, 4],
    [3, 4, 3, 4],
    [4, 4, 3, 2],
    [3, 2, 4, 3],
  ];

  double studentAvg(int i) {
    double sum = 0;
    for (int g in grades[i]) sum += g;
    return sum / subjects.length;
  }

  double subjectAvg(int j) {
    double sum = 0;
    for (var row in grades) sum += row[j];
    return sum / students.length;
  }

  String category(double avg) {
    if (avg >= 4.5) return 'Отличник';
    if (avg >= 3.5) return 'Хорошист';
    return 'Остальные';
  }

  print('Сводная таблица');
  String header = 'Студент'.padRight(22);
  for (String s in subjects) header += s.padRight(16);
  header += 'Средний балл';
  print(header);
  print('-' * 100);

  for (int i = 0; i < students.length; i++) {
    String row = students[i].padRight(22);
    for (int j = 0; j < subjects.length; j++) {
      row += grades[i][j].toString().padRight(16);
    }
    row += studentAvg(i).toStringAsFixed(2);
    print(row);
  }

  print('-' * 100);
  String avgRow = 'Средний по предмету'.padRight(22);
  for (int j = 0; j < subjects.length; j++) {
    avgRow += subjectAvg(j).toStringAsFixed(2).padRight(16);
  }
  print(avgRow);
  print('');

  print('Поиск по фамилии: Цистан');
  String search = 'Цистан';
  for (int i = 0; i < students.length; i++) {
    if (students[i].contains(search)) {
      for (int j = 0; j < subjects.length; j++) {
        print('  ${subjects[j]}: ${grades[i][j]}');
      }
      double avg = studentAvg(i);
      print('  Средний балл: ${avg.toStringAsFixed(2)}');
      print('  Категория: ${category(avg)}');
    }
  }
  print('');

  print('Уникальные оценки');
  Set<int> unique = {};
  for (var row in grades) {
    for (int g in row) unique.add(g);
  }
  List<int> sorted = unique.toList()..sort();
  print('  ${sorted.join(' ')}');
  print('');

  print('Максимум и минимум по каждому предмету');
  for (int j = 0; j < subjects.length; j++) {
    int max = grades[0][j], min = grades[0][j];
    for (int i = 1; i < students.length; i++) {
      if (grades[i][j] > max) max = grades[i][j];
      if (grades[i][j] < min) min = grades[i][j];
    }
    print('  ${subjects[j]}:');
    String maxNames = '';
    String minNames = '';
    for (int i = 0; i < students.length; i++) {
      if (grades[i][j] == max) maxNames += '${students[i]}  ';
      if (grades[i][j] == min) minNames += '${students[i]}  ';
    }
    print('    Макс ($max): $maxNames');
    print('    Мин  ($min): $minNames');
  }
  print('');

  print('Студенты с ровно одной двойкой');
  bool anyFound = false;
  for (int i = 0; i < students.length; i++) {
    int count = 0;
    int badSubject = -1;
    for (int j = 0; j < subjects.length; j++) {
      if (grades[i][j] == 2) {
        count++;
        badSubject = j;
      }
    }
    if (count == 1) {
      print('  ${students[i]} — ${subjects[badSubject]}');
      anyFound = true;
    }
  }
  if (!anyFound) print('  Таких студентов нет.');
  print('');

  print('Предметы с средним баллом выше общего');
  double totalSum = 0;
  int totalCount = 0;
  for (var row in grades) {
    for (int g in row) {
      totalSum += g;
      totalCount++;
    }
  }
  double overallAvg = totalSum / totalCount;
  print('  Общий средний: ${overallAvg.toStringAsFixed(2)}');
  for (int j = 0; j < subjects.length; j++) {
    double avg = subjectAvg(j);
    if (avg > overallAvg) {
      print('  ${subjects[j]} (${avg.toStringAsFixed(2)})');
    }
  }
  print('');

  print('Количество студентов по категориям');
  int excellent = 0, good = 0, other = 0;
  for (int i = 0; i < students.length; i++) {
    double avg = studentAvg(i);
    if (avg >= 4.5) excellent++;
    else if (avg >= 3.5) good++;
    else other++;
  }
  print('  Отличники: $excellent');
  print('  Хорошисты: $good');
  print('  Остальные: $other');
}