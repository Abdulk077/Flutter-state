import 'package:flutter/material.dart';
import 'package:states/db/db_handler.dart';
import 'package:states/db/db_handler.dart';
class MyWidget extends StatefulWidget {
  const MyWidget({super.key});

  @override
  State<MyWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sqflite'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final data = await DbHandler().readData();
            print(data);
          },
          child: Text('insert'),
        ),
      ),
    );
  }
}