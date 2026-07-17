import 'package:flutter/material.dart';
import 'add_task_screen.dart';

class App extends StatefulWidget {
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  // Saare tasks ko store karne ke liye list
  List<String> todoList = []; 

  Widget build(BuildContext context) {
   return Scaffold(
        appBar: AppBar(
          title: const Text(
            'TODO WORK',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        
        // Agar list khali hai toh message dikhao, nahi toh tasks ki list dikhao
        body: todoList.isEmpty
            ?  Center(child: Text('For Add New Task Tap on + button at bottom on corner'))
            : ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(child: Text('${index + 1}')),
                      title: Text(todoList[index]),
                    ),
                  );
                },
              ),

        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue,
          child:  Icon(Icons.add, color: Colors.white),
          onPressed: () {
            // Nayi screen par jao aur wahan se aane wale data ka wait (.then) karo
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) =>  AddTaskScreen()),
            ).then((newTask) {
              // Agar nayi screen se koi data wapas aaya hai
              if (newTask != null) {
                setState(() {
                  todoList.add(newTask); // List mein add karo aur screen refresh karo
                });
              }
            });
          },
        ),
      
    );
  }
}
/* import 'package:flutter/material.dart';
import 'add_task_screen.dart';
class App extends StatelessWidget {
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'TODO WORK',
            style: TextStyle(
              color: Colors.black,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.blueAccent,
          centerTitle: true,
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.blue, // Button ka color
          child: const Icon(
           Icons.add,
          color: Colors.white, // Icon ka color
  ),
  onPressed: () {
    Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => AddTaskScreen()),
);
  },
),
        
      ),
    );
  }
} 
*/