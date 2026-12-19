class Student {
  final String name;
  final String regNumber;
  final double gpa;

  Student({required this.name, required this.regNumber, required this.gpa});

  Student.fromJson(Map<String, dynamic> json)
    : name = json['name'] as String,
      regNumber = json['regNumber'] as String,
      gpa = (json['gpa'] as num).toDouble();

  bool get isPassing => gpa >= 2.0;

  @override
  String toString() => 'Student(name: $name, regNumber: $regNumber, gpa: $gpa)';
}

void main() {
  final students = [
    Student.fromJson({'name': 'Deniss', 'regNumber': '2024001', 'gpa': 3.75}),
    Student.fromJson({'name': 'Alice', 'regNumber': '2024002', 'gpa': 1.8}),
    Student.fromJson({'name': 'Bob', 'regNumber': '2024003', 'gpa': 2.5}),
  ];

  print('Passing students:');
  for (final student in students) {
    if (student.isPassing) {
      print(student);
    }
  }
}
