import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';
import 'dart:math';

class AreaCircleScreen extends StatefulWidget {
  @override
  State<AreaCircleScreen> createState() => _AreaCircleScreenState();
}

class _AreaCircleScreenState extends State<AreaCircleScreen> {
  TextEditingController radiusController = TextEditingController();

  void calculateArea() {
    if (radiusController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Please enter radius")));
      return;
    }

    double radius = double.parse(radiusController.text);
    double area = pi * radius * radius;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Area of Circle = $area")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Area of Circle")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: radiusController, hint: "Enter Radius"),
            SizedBox(height: 20),
            CustomButton(title: "Calculate", onPressed: calculateArea),
          ],
        ),
      ),
    );
  }
}
