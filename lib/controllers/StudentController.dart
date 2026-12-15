import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_flutter_exam/models/StudentModel.dart';

class StudentController extends GetxController {
  RxList<StudentModel> students = <StudentModel>[].obs;

  TextEditingController nameController = TextEditingController();
  TextEditingController idController = TextEditingController();
  TextEditingController avgController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    students.addAll([
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
      StudentModel(name: "Anas alhelou", id: "120222075", avg: "93"),
    ]);
  }

  void addStudent() {
    students.add(
      StudentModel(
        name: nameController.text,
        id: idController.text,
        avg: avgController.text,
      ),
    );
    nameController.clear();
    idController.clear();
    avgController.clear();
    update();
    Get.back();
  }

  void deleteStudent(int index) {
    students.removeAt(index);
    update();
  }
}
