import 'package:flutter/material.dart';
import 'tag_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Tag Widget Demo'),
        ),
        body: const Center(
          child: TagWidget(
            label: 'My Tag',
            onTap: null,
            onDelete: null,
          ),
        ),
      ),
    );
  }
}