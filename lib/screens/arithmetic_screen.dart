import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class ArithmeticScreen extends StatefulWidget {
  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  TextEditingController a = TextEditingController();
  TextEditingController b = TextEditingController();

  void calculate(String type) {
    double x = double.parse(a.text);
    double y = double.parse(b.text);
    double result = 0;

    if (type == "add") result = x + y;
    if (type == "sub") result = x - y;
    if (type == "mul") result = x * y;
    if (type == "div") result = x / y;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Result = $result")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Arithmetic Operations")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: a, hint: "Enter Number 1"),
            SizedBox(height: 10),
            CustomTextField(controller: b, hint: "Enter Number 2"),
            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(title: "Add", onPressed: () => calculate("add")),
                CustomButton(title: "Sub", onPressed: () => calculate("sub")),
              ],
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButton(title: "Mul", onPressed: () => calculate("mul")),
                CustomButton(title: "Div", onPressed: () => calculate("div")),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
