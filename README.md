import 'dart:io'; -> import library input output dart

class student, memiliki string name dan int score atau nilai:
class Student {
  String name;
  int score;

  Student(this.name, this.score); -> constructor untuk saat membuat sebuah Student
}

function untuk menghitung nilai rata-rata Student:
double calculateAverage(List<Student> students) { -> menerima list dari objek Student sebagai input
  int total = 0;
  for (var s in students) { -> loop untuk mendapatkan total score Student
    total += s.score;
  }
  return total / students.length; -> return hasil total nilai Student dibagi banyak Student
}

function utama:
void main() {
  stdout.write("How many students? "); -> tampilkan pesan dan terima input jumlah Student
  int count = int.parse(stdin.readLineSync()!); -> parse string ke int dan simpan jumlah Student ke count

  List<Student> students = []; -> buat list dari objek Student

  Loop memasukan data student:
  for (int i = 1; i <= count; i++) { -> ulangi loop sesuai banyak Student yang diinput
    stdout.write("Enter name for student $i: "); -> tampilkan pesan dan terima input nama Student
    String name = stdin.readLineSync()!; -> simpan nama Student ke name

    stdout.write("Enter score for $name: "); -> tampilkan pesan dan terima input nilai Student
    int score = int.parse(stdin.readLineSync()!); -> simpan nilai Student ke score

    students.add(Student(name, score)); -> buat objek Student baru dengan nama dan score sesuai input dan masukan ke dalam list students
  }

  inisialisasi variabel untuk nilai tertinggi dan terendah dengan nilai awal item pertama pada list:
  Student highest = students[0]; 
  Student lowest = students[0];

  looping mencari nilai tertinggi dan terendah:
  for (var s in students) { -> looping sebanyak jumlah Student di list students
    if (s.score > highest.score) highest = s; -> bandingkan skor tertinggi dengan skor sekarang
    if (s.score < lowest.score) lowest = s; -> bandingkan skor terendah dengan skor sekarang
  }

  panggil function calculateAverage untuk menghitung rata-rata nilai Student:
  double avg = calculateAverage(students);

  print nama dan nilai semua Student:
  print("\n--- Class Report ---");
  for (var s in students) { -> looping sebanyak jumlah Student di list students 
    print("${s.name}: ${s.score}");
  }

  print nilai rata-rata, tertinggi, dan terendah:
  print("\nAverage score: ${avg.toStringAsFixed(2)}");
  print("Highest: ${highest.name} (${highest.score})");
  print("Lowest: ${lowest.name} (${lowest.score})");
}


