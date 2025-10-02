import 'package:flutter/material.dart';
import 'package:pop_button/pop_button.dart';

void main() {
  runApp(const MaterialApp(home: MyApp()));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PopButton(onPressed: () {}, text: "Normal"),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PopButton(
                  onPressed: () {},
                  text: "Disabled",
                  isDisabled: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PopButton(
                  onPressed: () {},
                  text: "Loading",
                  isLoading: true,
                  buttonColor: Colors.deepOrange,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PopButton(
                  icon: Icons.login_rounded,
                  onPressed: () {},
                  text: "Icon Text",
                  buttonColor: Colors.indigo,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: PopButton(
                  icon: Icons.login_rounded,
                  buttonColor: Colors.redAccent,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
