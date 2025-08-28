import 'dart:io';

void main() {
  const double passingGrade = 60.0;
  const double assignmentWeight = 0.2;
  const double midtermWeight = 0.3;
  const double finalExamWeight = 0.5;

  print("Enter student name:");
  String? name = stdin.readLineSync() ?? "";

  print("Enter assignment score:");
  double assignment = double.parse(stdin.readLineSync() ?? "0");

  print("Enter midterm score:");
  double midterm = double.parse(stdin.readLineSync() ?? "0");

  print("Enter final exam score:");
  double finalExam = double.parse(stdin.readLineSync() ?? "0");

  double finalGrade =
      (assignment * assignmentWeight) +
      (midterm * midtermWeight) +
      (finalExam * finalExamWeight);

  String? result = finalGrade >= passingGrade ? "Passed" : "Failed";

  print("\nStudent: $name");
  print("Final Grade: ${finalGrade.toStringAsFixed(1)}");
  print("Result: $result");
}
