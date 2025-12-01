import 'package:flutter/material.dart';
import 'package:third_assignment/widgets/my_button.dart';
import 'package:third_assignment/widgets/my_text_from_field.dart';


class Palindrome extends StatefulWidget {
  const Palindrome({super.key});

  @override
  State<Palindrome> createState() => _PalindromeState();
}

class _PalindromeState extends State<Palindrome> {
  final TextEditingController numberController = TextEditingController();

  final _gap = SizedBox(height: 10);

  final _formKey = GlobalKey<FormState>();

  bool isPalindrome(int n) {
    int original = n;
    int rev = 0;

    while (n > 0) {
      int digit = n % 10;
      rev = rev * 10 + digit;
      n ~/= 10;
    }

    return rev == original;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Palindrome'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            MyTextFromField(
              labelText: "Enter a number",
                hintText: "e.g 121",
                controller: numberController,
                errorMessage: "Please enter a number",
            ),
            _gap,
            MyButton(
              text: 'Palindrome',
              onPressed: () {
                if(_formKey.currentState!.validate() ) {
                  int number = int.parse(numberController.text);
                    bool result = isPalindrome(number);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result
                            ? "$number is a Palindrome "
                            : "$number is not a Palindrome ")),
                    );
                }
              },
              ),
          ],
        ),
      ),
    );
  }
}