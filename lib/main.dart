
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
  foodMenu("ข้าวผัดหมู", "60บาท"),
  foodMenu("ข้าวผัดกุ้ง", "80บาท"),
  foodMenu("ผัดซีอิ๊ว", "55บาท"),
  foodMenu("ราดหน้าหมู", "65บาท"),
  foodMenu("ข้าวไข่เจียว", "40บาท"),
  foodMenu("ต้มยำกุ้ง", "120บาท"),
  foodMenu("ส้มตำไทย", "50บาท"),
  foodMenu("ผัดไทยกุ้งสด", "90บาท"),
  foodMenu("ข้าวมันไก่", "60บาท"),
  foodMenu("แกงเขียวหวานไก่", "100บาท"),
  foodMenu("พิซซ่าฮาวายเอี้ยน", "250บาท"),
  foodMenu("สปาเกตตีคาโบนาร่า", "180บาท"),
  foodMenu("แฮมเบอร์เกอร์", "120บาท"),
  foodMenu("ซูชิแซลมอน", "150บาท"),
  foodMenu("ราเมงญี่ปุ่น", "160บาท"),
  foodMenu("ไก่ทอดเกาหลี", "130บาท"),
  foodMenu("สเต๊กเนื้อ", "290บาท"),
];

  void _incrementCounter() {
  }

  @override
  Widget build(BuildContext context) {

    // คำนวณจำนวนเมนูทั้งหมด
    int totalMenu = menu.length;

    // คำนวณราคารวมทุกเมนู
    int totalPrice = menu.fold(0, (sum, food) {
      return sum + int.parse(
        food.price.replaceAll("บาท", "").trim()
      );
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      body: Column(
        children: [

          // แสดงจำนวนเมนูและราคารวม
          Text(
            "ร้านนี้ มี $totalMenu เมนู, รวมราคาทุกเมนู เท่ากับ $totalPrice บาท",
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 0, 113, 206),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (BuildContext context, int index) {

                foodMenu food = menu[index];

                return ListTile(
                  leading: Icon(Icons.add_shopping_cart_sharp),

                  title: Text(
                    "เมนูที่ ${index + 1}",
                    style: TextStyle(fontSize: 35),
                  ),

                  subtitle: Text(
                    food.name + " ราคา " + food.price,
                    style: TextStyle(
                      fontSize: 25,
                      color: Colors.red,
                    ),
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
