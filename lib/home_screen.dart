import 'package:batch4_flutter_classes/first_screen.dart';
import 'package:batch4_flutter_classes/main.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () async {
                // Navigator.pushNamed(context, '/first');

                // final result = await Navigator.push(
                //   context,
                //   MaterialPageRoute(builder: (context) => FirstScreen(data: 'Ashif',)),
                // );
                // //
                // if (result != null) {
                //   ScaffoldMessenger.of(
                //     context,
                //   ).showSnackBar(SnackBar(content: Text('Received: $result')));
                // }

                Navigator.pushNamed(
                  context,
                  '/first',
                  arguments: ScreenArguments('Hello Ashif!'),
                );
              },
              child: Text('Go to First Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
