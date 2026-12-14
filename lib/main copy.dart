import 'package:material_ui/material_ui.dart';
import 'foodMenu.dart';
void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 93, 0, 255),
        ),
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

  List<foodMenu> menu = [
    foodMenu("กะเพราไก่", "50บาท"),
    foodMenu("กะเพราเป็ด", "150บาท"),
    foodMenu("กะเพราไก่กรอบ", "350บาท"),
    foodMenu("กะเพราหมูสับ", "450บาท"),
    foodMenu("กะเพราเนื้อริบอาย", "550บาท"),
  ];

  int number = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Column(
        children: [
          Text(
            'กดปุ่ม เพื่อเพิ่มค่า ตัวเลข',
            style: const TextStyle(fontSize: 25, color: Colors.red),
          ),
          Text(
            '$number',
            style: const TextStyle(fontSize: 30, color: Colors.red),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  title: Text('เมนูที่ ${index + 1}'),
                  subtitle: Text('รายละเอียดของเมนูที่ ${index + 1}'),
                );
              },
            ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}