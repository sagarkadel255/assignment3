import 'package:flutter/material.dart';
import 'simple_interest_screen.dart';
import 'arithmetic_screen.dart';
import 'palindrome_screen.dart';
import 'area_circle_screen.dart';

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Assignment 3 Dashboard"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DashboardButton(title: "Simple Interest", screen: SimpleInterestScreen()),
            SizedBox(height: 15),
            DashboardButton(title: "Arithmetic", screen: ArithmeticScreen()),
            SizedBox(height: 15),
            DashboardButton(title: "Palindrome", screen: PalindromeScreen()),
            SizedBox(height: 15),
            DashboardButton(title: "Area of Circle", screen: AreaCircleScreen()),
          ],
        ),
      ),
    );
  }
}

class DashboardButton extends StatelessWidget {
  final String title;
  final Widget screen;

  DashboardButton({required this.title, required this.screen});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          textStyle: TextStyle(fontSize: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Text(title),
      ),
    );
  }
}
