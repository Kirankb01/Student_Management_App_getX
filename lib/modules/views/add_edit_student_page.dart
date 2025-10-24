import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student_management_app/core/constants/app_colors.dart';
import 'package:student_management_app/core/utils/validators.dart';
import 'package:student_management_app/core/widgets/custom_button.dart';
import 'package:student_management_app/core/widgets/custom_header.dart';
import 'package:student_management_app/core/widgets/custom_textfield.dart';
import 'package:student_management_app/data/models/student_model.dart';
import '../controllers/student_controller.dart';

class AddStudentScreen extends StatefulWidget {
  const AddStudentScreen({super.key});

  @override
  State<AddStudentScreen> createState() => _AddStudentScreenState();
}

class _AddStudentScreenState extends State<AddStudentScreen> {
  final StudentController controller = Get.find<StudentController>();

  final _formKey = GlobalKey<FormState>();
  late final TextEditingController nameController;
  late final TextEditingController ageController;
  late final TextEditingController studentClassController;
  late final TextEditingController parentNameController;

  StudentModel? editingStudent;

  @override
  void initState() {
    super.initState();

    editingStudent = Get.arguments as StudentModel?;
    nameController = TextEditingController(text: editingStudent?.name ?? "");
    ageController = TextEditingController(text: editingStudent?.age ?? "");
    studentClassController = TextEditingController(
      text: editingStudent?.studentClass ?? "",
    );
    parentNameController = TextEditingController(
      text: editingStudent?.parentName ?? "",
    );
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      if (editingStudent != null) {
        controller.updateStudent(
          editingStudent!,
          name: nameController.text.trim(),
          age: ageController.text.trim(),
          studentClass: studentClassController.text.trim(),
          parentName: parentNameController.text.trim(),
        );
      } else {
        controller.addStudent(
          name: nameController.text.trim(),
          age: ageController.text.trim(),
          studentClass: studentClassController.text.trim(),
          parentName: parentNameController.text.trim(),
        );
      }
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = editingStudent != null;

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            CustomHeader(
              title: isEditing ? "Edit Student" : "Add Student",
              showBackButton: true,
              onBack: () => Get.back(),
            ),

            SizedBox(height: 15),
            // Form
            Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      controller: nameController,
                      label: "Student Name",
                      prefixIcon: Icons.person,
                      validator: Validators.required,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: ageController,
                      label: "Age",
                      prefixIcon: Icons.cake,
                      keyboardType: TextInputType.number,
                      validator: Validators.required,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: studentClassController,
                      label: "Class",
                      prefixIcon: Icons.school,
                      validator: Validators.required,
                    ),
                    const SizedBox(height: 16),
                    CustomTextField(
                      controller: parentNameController,
                      label: "Parent Name",
                      prefixIcon: Icons.family_restroom,
                      validator: Validators.required,
                    ),
                    const SizedBox(height: 32),
                    CustomButton(
                      label: isEditing ? "Update Student" : "Add Student",
                      onPressed: submitForm,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
