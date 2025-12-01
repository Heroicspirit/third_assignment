import 'package:flutter/material.dart';
import 'package:third_assignment/widgets/my_button.dart';
import 'package:third_assignment/widgets/my_text_from_field.dart';

class AreaOfCrircle extends StatefulWidget {
  const AreaOfCrircle({super.key});

  @override
  State<AreaOfCrircle> createState() => _AreaOfCrircleState();
}

class _AreaOfCrircleState extends State<AreaOfCrircle> {

final TextEditingController raduiscontroller =TextEditingController();

final _gap = SizedBox(height: 10);
final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of circle'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            MyTextFromField(
            labelText: "enter the raduis number",
            hintText: "12", 
            controller: raduiscontroller,
            errorMessage: "please enter the raduis "
            ),
            _gap,
            MyButton(
              text:'Area of cricle',
              onPressed: () {
                if (_formKey.currentState!.validate()){
                  double raduis = double.parse(raduiscontroller.text);
                  double area = 3.14 * raduis * raduis;
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('The area of circle is $area')),
                  );
                }
            }
            ),
          ],
        ),
      ),
    );
  }
}