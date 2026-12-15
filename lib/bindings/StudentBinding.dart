import 'package:get/get.dart';
import 'package:mid_flutter_exam/controllers/StudentController.dart';

class StudentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<StudentController>(() => StudentController());
  }
}
