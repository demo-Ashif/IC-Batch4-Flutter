import 'package:flutter/material.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key, this.data});

  final String? data;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Data: $data'),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/second');
                // Navigator.pushReplacementNamed(context, '/second');
              },
              child: Text('Go To Second Screen'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context,'Ashif');
              },
              child: Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
