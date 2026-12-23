void main() {
  List<int> scores = [72, 45, 88, 91, 38, 64];

  var passing = scores.where((s) => s >= 50).toList();
  print('Passing scores: $passing');

  double average = passing.reduce((a, b) => a + b) / passing.length;
  print('Average: $average');

  int highest = scores.reduce((a, b) => a > b ? a : b);
  print('Highest: $highest');

  Map<String, String> grades = {'Deniss': 'A', 'Alice': 'B', 'Bob': 'C'};

  grades.forEach((name, grade) {
    print('$name: $grade');
  });
}
