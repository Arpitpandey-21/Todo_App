import 'package:flutter/material.dart';

class AddTaskScreen extends StatefulWidget {
  _AddTaskScreenState createState() => _AddTaskScreenState();
}

// yeh dusri class h jo asli kaam krti h
class _AddTaskScreenState extends State<AddTaskScreen> {
  final TextEditingController _taskController = TextEditingController();

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Task'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Charo taraf se thodi jagah
        child: Column(
          children: [
            // Yeh widget input box banata hai notes likhne ke liye
            TextField(
              controller: _taskController,
              decoration: const InputDecoration(
                labelText: 'Aj kya kya plan likho yaha babu!!!!',
                border: OutlineInputBorder(), // Box jaisa border
              ),
            ),
            const SizedBox(height: 20), // Thoda sa gap dene ke liye
            
            // Save karne ke liye button
            ElevatedButton(
  onPressed: () { // Jab button dabega tab ye code chalega

    if (_taskController.text.trim().isNotEmpty) {
      // _taskController -> Ye TextField ko control karta hai
      // .text -> User ne jo likha hai usko nikalta hai
      // .trim() -> Starting aur ending ke extra spaces hata deta hai
      // .isNotEmpty -> Check karta hai ki kuch likha hai ya nahi
      // Agar box khaali nahi hai tab hi andar wala code chalega

      Navigator.pop(context, _taskController.text.trim());
      // Navigator.pop -> Is screen/dialog ko band karo
      // context -> Kaunsi screen band karni hai uski information
      // _taskController.text.trim() -> Jo user ne task likha hai
      // Wo value previous screen ko wapas bhej do
    }

  },
  child: const Text('Save Work'), // Button par jo text dikh raha hai
)
          ],
        ),
      ),
    );
  }
}
