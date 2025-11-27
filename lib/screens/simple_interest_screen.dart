import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class SimpleInterestScreen extends StatefulWidget {
  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  TextEditingController p = TextEditingController();
  TextEditingController r = TextEditingController();
  TextEditingController t = TextEditingController();

  void calculateSI() {
    double principal = double.parse(p.text);
    double rate = double.parse(r.text);
    double time = double.parse(t.text);

    double si = (principal * rate * time) / 100;

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("Simple Interest = $si")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Simple Interest")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: p, hint: "Enter Principal"),
            SizedBox(height: 10),
            CustomTextField(controller: r, hint: "Enter Rate"),
            SizedBox(height: 10),
            CustomTextField(controller: t, hint: "Enter Time"),
            SizedBox(height: 20),
            CustomButton(title: "Calculate", onPressed: calculateSI)
          ],
        ),
      ),
    );
  }
}
