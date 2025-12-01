import 'package:flutter/material.dart';
import 'package:third_assignment/screen/area_of_crircle.dart';
import 'package:third_assignment/screen/arthimetic.dart';
import 'package:third_assignment/screen/palindrome.dart';
import 'package:third_assignment/screen/simple_interest.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard"),backgroundColor: Colors.lightBlue),
      body: Column(
        children: [
          SizedBox(
            child: ElevatedButton(onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Arthimetic()),
              );
            },
                child: Text("arthimetic", style: TextStyle(fontSize: 20)),
            ),
          ),SizedBox(height: 10),
          SizedBox(
            child: ElevatedButton(onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AreaOfCrircle()),
              );
            },
                child:Text("area of cricle", style: TextStyle(fontSize: 20)),
                ),
            ),SizedBox(
            child: ElevatedButton(onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SimpleInterest()),
              );
            },
                child: Text("simple interest", style: TextStyle(fontSize: 20)),
            ),
          ), SizedBox(height: 10),
          SizedBox(
            child: ElevatedButton(onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const Palindrome()),
              );
            },
                child: Text("palindrome",style: TextStyle(fontSize: 20)),
            ),
          ),
        ],
      ),
    );
  }
}
