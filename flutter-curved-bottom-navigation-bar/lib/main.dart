import 'package:material_ui/material_ui.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Curved Navigation Bar Demo',
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _page = 0;
  GlobalKey<CurvedNavigationBarState> _bottomNavigationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Curved Navigation Bar')),
      bottomNavigationBar: CurvedNavigationBar(
        key: _bottomNavigationKey,
        index: 0, //default index
        items: [
          Icon(Icons.add, size: 30),
          Icon(Icons.list, size: 30),
          Icon(Icons.compare, size: 30),
          Icon(Icons.person, size: 30),
          Icon(Icons.share, size: 30),
        ],
        color: Colors.blueAccent, //background color
        buttonBackgroundColor: Colors.blueAccent, //button background color
        backgroundColor: Colors.blueAccent, //overall background color
        animationCurve: Curves.easeInOut,
        animationDuration: Duration(milliseconds: 600),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
        letIndexChange: (index) {
          // Returns true if the change should be allowed
          return true;
        },
      ),
      body: Center(
        child: Text(
          'Page Number: $_page',
          style: TextStyle(fontSize: 24.0),
        ),
      ),
    );
  }
}
