
import 'package:flutter/material.dart';
import 'package:third_assignment/widgets/my_button.dart';
import 'package:third_assignment/widgets/my_text_from_field.dart';

class Arthimetic extends StatefulWidget {
  const Arthimetic({super.key});

  @override
  State<Arthimetic> createState() => _ArthimeticState();
}

class _ArthimeticState extends State<Arthimetic>{


  final TextEditingController firstcontroller = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  final _gap = SizedBox(height: 10);

  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Arthimetic'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: _formkey,
          child: Column(
            children: [
              MyTextFromField(
                labelText: 'Enter the number',
                hintText: '15',
                controller: firstcontroller,
                errorMessage: 'please enter the number',
                ),
                _gap,
                MyTextFromField(labelText: 'Enter the second number',
                hintText: '20',
                controller: secondController,
                errorMessage: 'Please enter the second number'
                ),
                _gap,
                MyButton(
                  text:'ADD',
                  onPressed: () {
                    if (_formkey.currentState!.validate()){
                      int firstNo = int.parse(firstcontroller.text);
                      int secondNo = int.parse(secondController.text);
                      int sum=firstNo + secondNo;

                      ScaffoldMessenger.of(
                        context,
                        ).showSnackBar(SnackBar(content: Text ("Sum is $sum")));
                    }
                  },
                ),
                _gap,
                MyButton(
                  text: "Subtraction",
                  onPressed: () {
                    if (_formkey.currentState!.validate()){
                    int firstNo = int.parse(firstcontroller.text);
                    int secondNo = int.parse(secondController.text);
                    int sub = firstNo - secondNo;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Difference is $sub")),
                    );
                    }
                  })
            ],
          ),
        ),
      )
    );
  }
}
