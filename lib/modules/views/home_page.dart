import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_management_app/core/widgets/custom_header.dart';
import 'package:student_management_app/modules/controllers/student_controller.dart';
import 'package:student_management_app/modules/views/student_details_page.dart';
import 'package:student_management_app/modules/widgets/student_card_widget.dart';
import '../../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<StudentController>();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          CustomHeader(
            title: "PlaySchool",
            subtitle: "Class 01 B",
            showAddButton: true,
            onAdd: () => Get.toNamed(AppRoutes.addStudent),
            searchController: controller.searchController,
            onSearchChanged: controller.searchStudents,
          ),

          const SizedBox(height: 10),

          Expanded(
            child: Obx(() {
              final students = controller.students;

              if (students.isEmpty) {
                return const Center(
                  child: Text(
                    "No students found",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                );
              }

              return GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 10,
                ),
                itemCount: students.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 4.7 / 5,
                ),
                itemBuilder: (context, index) {
                  final student = students[index];
                  return StudentCardWidget(
                    student: student,
                    onTap: () =>
                        Get.to(() => StudentDetailsPage(student: student)),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
