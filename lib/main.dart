import 'package:flutter/material.dart';
import 'package:flutter_myapp/profilepage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // return MaterialApp(home: Text("Jay"));
    return const MaterialApp(home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        bottomOpacity: 0,
        title: const Text("Whatsapp"),
        backgroundColor: Colors.yellow,
        actions: const [
          Icon(Icons.search),
          Icon(Icons.settings),
          Icon(Icons.accessibility_new),
        ],
        leading: const CircleAvatar(
          backgroundColor: Colors.cyan,
          child: Text("J"),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const Text(
              "Testing",
              style: TextStyle(fontSize: 20, color: Colors.red),
            ),
            const CircleAvatar(backgroundColor: Colors.amber, child: Text("J")),
            ElevatedButton(
              onPressed: () {
                print("Button clicked");
                // Navigator.pushReplacement(
                //   context,
                //   MaterialPageRoute(builder: (context) => const Profilepage()),
                // );
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Profilepage()),
                );
              },
              child: const Text("Click Me"),
            ),
            TextButton(onPressed: () {}, child: const Text("Click Now")),
            OutlinedButton(onPressed: () {}, child: const Text("Click Later")),
            IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
            Container(
              width: 100,
              height: 100,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text("Jay"),
            ),
            Container(
              width: 100,
              height: 100,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 2),
                image: const DecorationImage(
                  image: AssetImage("image/flutter.JPG"),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(Colors.amber, BlendMode.color),
                ),
              ),
            ),
            ClipOval(
              child: Image.network(
                "https://picsum.photos/200/300",
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
            Row(
              children: [
                Container(
                  width: 500,
                  height: 500,
                  color: Colors.pink,
                  child: const Text("Jay1"),
                ),
                Container(
                  width: 500,
                  height: 500,
                  color: Colors.red,
                  child: const Text("Jay2"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// class NewApp2 extends StatefulWidget {
//   const NewApp2({super.key});

//   @override
//   State<NewApp2> createState() => _NewAppState2();
// }

// class _NewAppState2 extends State<NewApp2> {
//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }
