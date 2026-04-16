import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomepageState extends State<HomepageScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text("Hello world!")
          ],
        ),
      ),
    );
  }
}

class HomepageScreen extends StatefulWidget {
  const HomepageScreen({super.key, required this.title});

  final String title;

  @override
  State<HomepageScreen> createState() => HomepageState();
}