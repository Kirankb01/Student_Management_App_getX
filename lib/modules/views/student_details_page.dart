import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_management_app/core/widgets/custom_header.dart';
import 'package:student_management_app/core/widgets/delete_confirmation_dialog.dart';
import 'package:student_management_app/data/models/student_model.dart';
import 'package:student_management_app/modules/controllers/student_controller.dart';
import 'package:student_management_app/modules/widgets/info_card_widget.dart';
import '../../routes/app_routes.dart';

class StudentDetailsPage extends StatelessWidget {
  final StudentModel student;

  const StudentDetailsPage({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StudentController>();

    return Obx(() {
      final updatedStudent = controller.students.firstWhere(
        (s) => s.key == student.key,
        orElse: () => student,
      );

      return Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CustomHeader(
                title: "Student Details",
                showBackButton: true,
                onBack: () => Get.back(),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 30,
                  horizontal: 15,
                ),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 25,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Text(
                            updatedStudent.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepPurple.shade800,
                            ),
                          ),
                          const SizedBox(height: 8),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.school,
                                color: Colors.deepPurple.shade400,
                                size: 20,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "Class ${updatedStudent.studentClass}",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey.shade700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),

                          Container(
                            width: 60,
                            height: 3,
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade200,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    InfoCardWidget(
                      icon: Icons.cake,
                      title: "Age",
                      value: updatedStudent.age,
                    ),
                    const SizedBox(height: 12),
                    InfoCardWidget(
                      icon: Icons.person,
                      title: "Parent",
                      value: updatedStudent.parentName,
                    ),

                    const SizedBox(height: 50),

                    SizedBox(
                      width: 230,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepPurple,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        onPressed: () {
                          Get.toNamed(
                            AppRoutes.addStudent,
                            arguments: updatedStudent,
                          );
                        },
                        icon: const Icon(Icons.edit, color: Colors.white),
                        label: const Text(
                          "Edit Student",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      width: 230,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => showDeleteConfirmationDialog(
                          title: "Delete Student",
                          message:
                              "Are you sure you want to delete ${updatedStudent.name}?",
                          onConfirm: () {
                            controller.deleteStudent(updatedStudent);
                            Get.back();
                            Get.back();
                          },
                        ),
                        icon: const Icon(Icons.delete, color: Colors.white),
                        label: const Text(
                          "Delete Student",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
