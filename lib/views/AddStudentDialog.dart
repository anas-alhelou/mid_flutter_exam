import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_flutter_exam/controllers/StudentController.dart';

class AddStudentDialog extends GetView<StudentController> {
  const AddStudentDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Add Student",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              Text(
                "Add name Student",
                style: TextStyle(fontSize: 16, color: Colors.green),
              ),
              SizedBox(height: 6),
              TextField(
                controller: controller.nameController,
                decoration: InputDecoration(
                  hintText: "name Student",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text(
                "Add id Student",
                style: TextStyle(fontSize: 16, color: Colors.green),
              ),
              SizedBox(height: 6),
              TextField(
                controller: controller.idController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "Id",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 16),
              Text("AVG", style: TextStyle(fontSize: 16, color: Colors.green)),
              SizedBox(height: 6),
              TextField(
                controller: controller.avgController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  hintText: "avg",
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    controller.addStudent();
                  },
                  child: Text(
                    "Add",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
