import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
      ),
      body: Column(
        children: [
          FutureBuilder(
            future: Hive.openBox('mybox'),
            builder: (context,snapshot){
              return Column(
                children: [
                  ListTile(
                    title: Text(snapshot.data!.get('name').toString()),
                    subtitle: Text("Click the button to store data"),
                    trailing: IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () async {
                        snapshot.data!.put('name', 'New Name');


                        setState(() {}); // Refresh the UI
                      },
                    ),
                  ),
                ],
                );

            }
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var box = await Hive.openBox('myBox');
          var box2 = await Hive.openBox('mybox');
          box2.put('id', 1);
          box2.put('description', 'Sample Todo'); 
          box.put('name', 'abdul');
           // Example of storing data
          // Action to perform when the button is pressed
        },
        child: const Icon(Icons.add),
      ),

    );
  }
}