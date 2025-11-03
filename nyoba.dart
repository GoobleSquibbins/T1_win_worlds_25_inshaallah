import 'dart:io';

class Student {
  String name;
  int score;

  Student(this.name, this.score);
}

double calculateAverage(List<Student> students) {
  int total = 0;
  for (var s in students) {
    total += s.score;
  }
  return total / students.length;
}

void main() {
  stdout.write("How many students? ");
  int count = int.parse(stdin.readLineSync()!);

  List<Student> students = [];

  for (int i = 1; i <= count; i++) {
    stdout.write("Enter name for student $i: ");
    String name = stdin.readLineSync()!;

    stdout.write("Enter score for $name: ");
    int score = int.parse(stdin.readLineSync()!);

    students.add(Student(name, score));
  }

  Student highest = students[0];
  Student lowest = students[0];

  for (var s in students) {
    if (s.score > highest.score) highest = s;
    if (s.score < lowest.score) lowest = s;
  }

  double avg = calculateAverage(students);

  print("\n--- Class Report ---");
  for (var s in students) {
    print("${s.name}: ${s.score}");
  }

  print("\nAverage score: ${avg.toStringAsFixed(2)}");
  print("Highest: ${highest.name} (${highest.score})");
  print("Lowest: ${lowest.name} (${lowest.score})");
}
