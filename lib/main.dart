import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tab Example',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String dropdownValue = "One";

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("My App"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Tab 1"),
              Tab(text: "Tab 2"),
            ],
          ),
        ),
        body: TabBarView(children: [firstScreen(), secondScreen()]),
      ),
    );
  }

  Widget firstScreen() {
    return ListView.separated(
      itemCount: 5,
      separatorBuilder: (context, index) {
        return Divider();
      },
      itemBuilder: (context, index) {
        return ListTile(
          leading: Icon(Icons.settings),
          title: Text("Item ${index + 1}"),
          subtitle: Text("Description of item"),
        );
      },
    );
  }

  Widget secondScreen() {
    return Column(
      children: [
        SizedBox(height: 15),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: DropdownButton<String>(
            value: dropdownValue,
            isExpanded: true,
            items: [
              "One",
              "Two",
              "Three",
            ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (value) {
              setState(() {
                dropdownValue = value!;
              });
            },
          ),
        ),

        SizedBox(height: 10),
        IconButton(icon: Icon(Icons.add_circle, size: 40), onPressed: () {}),

        SizedBox(height: 10),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: NetworkImage("https://m.media-amazon.com/images/I/81kzd4SrHJL._AC_SX679_.jpgf"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Text(
                  "Welcome",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    backgroundColor: Colors.black45,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
