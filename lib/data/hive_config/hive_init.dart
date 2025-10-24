import 'package:hive_flutter/hive_flutter.dart';
import '../models/student_model.dart';
import '../../core/constants/hive_boxes.dart';

class HiveInit {
  static Future<void> init() async {
    await Hive.initFlutter();

    if (!Hive.isAdapterRegistered(StudentModelAdapter().typeId)) {
      Hive.registerAdapter(StudentModelAdapter());
    }

    await Hive.openBox<StudentModel>(HiveBoxes.students);
  }
}
