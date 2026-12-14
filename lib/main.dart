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

  void _incrementCounter() {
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
          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (BuildContext context, int index) {
                foodMenu food = menu[index];
                return ListTile(
                  leading: Icon(Icons.add_shopping_cart_sharp), //Icon
                  title: Text("เมนูที่ ${index+ 1}",
                  style: TextStyle(fontSize: 35),
                  ),
                  subtitle: Text(
                    food.name + " ราคา " + food.price,
                    style: TextStyle(fontSize: 25, color: Colors.red),
                     ),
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