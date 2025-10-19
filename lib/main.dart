import 'package:batch4_flutter_classes/first_screen.dart';
import 'package:batch4_flutter_classes/home_screen.dart';
import 'package:batch4_flutter_classes/second_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      // home: FirstScreen(),
      initialRoute: '/home',
      routes: {
        '/home': (context) => HomeScreen(),
        // '/first': (context) => FirstScreen(),
        // '/second': (context) => SecondScreen(),
      },

      onGenerateRoute: (settings) {
        if (settings.name == '/first') {
          final args = settings.arguments as ScreenArguments;
          return MaterialPageRoute(
            builder: (context) => FirstScreen(data: args.message),
          );
        }

        return null;
      },

      onUnknownRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) =>
              Scaffold(body: Center(child: Text('404- Page not found'))),
        );
      },
    );
  }
}

class ScreenArguments {
  final String message;

  ScreenArguments(this.message);
}
