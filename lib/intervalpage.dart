import 'package:flutter/material.dart';
import 'package:login/home.dart';
import 'package:login/provider_home.dart';

void main() => runApp(interval());

class interval extends StatefulWidget {
  const interval({super.key});

  @override
  State<interval> createState() => _intervalState();
}

class _intervalState extends State<interval> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Interval")),
        body: Row(
          children: [
            Expanded(
              child: Container(
                color: Colors.blue,
                child: Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(),
                        ),
                      );
                    },
                    child: Text('home page '),
                  ),
                ),
              ),
            ),
            SizedBox(width: 20), // Space between buttons
            Expanded(
              child: Container(
                color: Colors.blue,
                child: Center(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const providerhome(),
                        ),
                      );
                    },
                    child: Text('provider home page '),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
