import 'package:flutter/material.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_button.dart';

class PalindromeScreen extends StatefulWidget {
  @override
  State<PalindromeScreen> createState() => _PalindromeScreenState();
}

class _PalindromeScreenState extends State<PalindromeScreen> {
  TextEditingController word = TextEditingController();

  void checkPalindrome() {
    String input = word.text;
    String reversed = input.split('').reversed.join('');

    String msg =
        input == reversed ? "$input is a Palindrome" : "$input is NOT Palindrome";

    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Palindrome Checker")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CustomTextField(controller: word, hint: "Enter word"),
            SizedBox(height: 20),
            CustomButton(title: "Check", onPressed: checkPalindrome),
          ],
        ),
      ),
    );
  }
}
