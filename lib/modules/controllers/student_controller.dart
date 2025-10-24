import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../../data/models/student_model.dart';
import '../../core/constants/hive_boxes.dart';

class StudentController extends GetxController {
  var students = <StudentModel>[].obs;

  late Box<StudentModel> studentBox;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();

    studentBox = Hive.box<StudentModel>(HiveBoxes.students);

    students.assignAll(studentBox.values.toList());
  }

  void addStudent({
    required String name,
    required String age,
    required String studentClass,
    required String parentName,
  }) {
    final student = StudentModel(
      name: name,
      age: age,
      studentClass: studentClass,
      parentName: parentName,
    );

    studentBox.add(student);
    students.add(student);
  }

  void deleteStudent(StudentModel student) {
    student.delete();
    students.remove(student);
  }

  void updateStudent(
    StudentModel student, {
    required String name,
    required String age,
    required String studentClass,
    required String parentName,
  }) {
    student
      ..name = name
      ..age = age
      ..studentClass = studentClass
      ..parentName = parentName;

    student.save();

    final index = students.indexWhere((s) => s.key == student.key);
    if (index != -1) {
      students[index] = student;
    }
  }

  void searchStudents(String query) {
    final allStudents = studentBox.values.toList();
    if (query.isEmpty) {
      students.assignAll(allStudents);
    } else {
      students.assignAll(
        allStudents.where(
          (s) => s.name.toLowerCase().contains(query.toLowerCase()),
        ),
      );
    }
  }
}
