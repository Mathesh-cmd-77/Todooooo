import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  List<String> list1 = [];
  TextEditingController texteditor = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'To Do list',
            style: TextStyle(fontStyle: FontStyle.italic),
          ),
          backgroundColor: const Color.fromARGB(255, 31, 85, 211),
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.all(5),
                    child: TextField(
                      controller: texteditor,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text('Enter a task to create a list'),
                      ),
                    ),
                  ),
                ),
                MaterialButton(
                  color: const Color.fromARGB(255, 250, 246, 246),
                  height: 45,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  onPressed: () {
                    if (texteditor.text.trim().isNotEmpty) {
                      setState(() {
                        list1.add(texteditor.text);
                        texteditor.clear();
                      });
                    }
                  },
                  child: Text('click'),
                ),
              ],
            ),

            Flexible(
              child: ListView.builder(
                itemCount: list1.length,
                itemBuilder: (context, index) {
                  return Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(10),
                          child: Text(list1[index]),
                        ),
                      ),
                      MaterialButton(
                        child: Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          setState(() {
                            list1.removeAt(index);
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
