import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 93, 0, 255)),
      ),
      home: const MyHomePage(title: 'Mon-4'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}
class _MyHomePageState extends State<MyHomePage> {
  int number = 0;
  void _incrementCounter() {
    setState(() {
      
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> data = [];

    data.add( Text(
              'กดปุ่ม เพื่อค่า ตัวเลข',
              style: TextStyle(fontSize: 40, color: Colors.red),
              ),);
    data.add( 
      Text('$number', style: TextStyle(fontSize: 40, color: Colors.red),
    ));
    //ata.add(Text("เพิ้มข้อมูล 1"));
    //data.add(Text("เพิ้มข้อมูล 2"));
    for (var i  = 1; i <= number; i++){
      data.add(Text("เพิ่มข้อมูล จาก For รอบที่ + $i"));
    }
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(child: ListView(children: data)),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
