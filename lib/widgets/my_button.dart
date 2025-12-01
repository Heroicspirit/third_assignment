import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
    const MyButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.color,
    });

    final VoidCallback onPressed;
    final String text;
    final Color ? color;

@override
  Widget build(BuildContext context) {
    return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                
            ),
            onPressed: onPressed, 
            child: Text(
                text,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                ),
            )),
    );
    }
}