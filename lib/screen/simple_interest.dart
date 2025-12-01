import 'package:flutter/material.dart';
import 'package:third_assignment/widgets/my_button.dart';
import 'package:third_assignment/widgets/my_text_from_field.dart';

class SimpleInterest extends StatefulWidget {
  const SimpleInterest({super.key});

  @override
  State<SimpleInterest> createState() => _SimpleInterestState();
}

class _SimpleInterestState extends State<SimpleInterest> {

final TextEditingController firstController = TextEditingController();
final TextEditingController secondController = TextEditingController();
final TextEditingController thirdController = TextEditingController();

  final _gap = SizedBox(height: 10);

  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SI')),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              MyTextFromField(
                labelText: "Enter principle",
                hintText: "e.g 100",
                controller: firstController,
                errorMessage: "Please enter principle",
              ),
              _gap,
              MyTextFromField(
                labelText: "Enter rate",
                hintText: "e.g 12",
                controller: secondController,
                errorMessage: "Please enter rate",
              ),
              _gap,
              MyTextFromField(
                labelText: "Enter time",
                hintText: "e.g 12",
                controller: thirdController,
                errorMessage: "Please enter time",
              ),
              MyButton(
                text: "SI",
                onPressed: () {
                if (_formKey.currentState!.validate()) {
                    double principle = double.parse(firstController.text);
                    double rate = double.parse(secondController.text);
                    double time = double.parse(thirdController.text);
                    double SI = (principle * rate *time ) / 100;
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Sum is $SI")));
                  }
                }
                ),
            ],
          ),
        ),
      ),
    );
  }
}