import 'package:get/get.dart';
import 'package:student_management_app/modules/bindings/student_binding.dart';
import 'package:student_management_app/modules/views/add_edit_student_page.dart';
import 'package:student_management_app/modules/views/home_page.dart';
import 'package:student_management_app/modules/views/student_details_page.dart';
import 'package:student_management_app/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
      binding: StudentBinding(),
    ),
    GetPage(
      name: AppRoutes.addStudent,
      page: () => AddStudentScreen(),
      binding: StudentBinding(),
    ),
    GetPage(
      name: AppRoutes.studentDetails,
      page: () => StudentDetailsPage(student: Get.arguments),
      binding: StudentBinding(),
    ),
  ];
}
