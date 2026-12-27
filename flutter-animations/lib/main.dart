import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animations',
      theme: ThemeData(colorSchemeSeed: Colors.blue),
      home: FadeInAnimationPage(),
    );
  }
}

class FadeInAnimationPage extends StatefulWidget {
  @override
  _FadeInAnimationPageState createState() => _FadeInAnimationPageState();
}

class _FadeInAnimationPageState extends State<FadeInAnimationPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize the AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    // Define the Tween
    _animation = Tween<double>(begin: 0, end: 1).animate(_controller);

    // Start the animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose the controller to free resources
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Animations')),
      body: Center(
        child: FadeInText(animation: _animation, text: 'Hello, Flutter!'),
      ),
    );
  }



}



class FadeInText extends AnimatedWidget {
  final String text;

  FadeInText({required Animation<double> animation, required this.text})
      : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    final animation = listenable as Animation<double>;
    return Opacity(
      opacity: animation.value,
      child: Text(
        text,
        style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
      ),
    );
  }
}



class ScaleButtonAnimationPage extends StatefulWidget {
  @override
  _ScaleButtonAnimationPageState createState() => _ScaleButtonAnimationPageState();
}

class _ScaleButtonAnimationPageState extends State<ScaleButtonAnimationPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1, end: 1.2).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown() {
    _controller.forward(); // Scale up
  }

  void _onTapUp() {
    _controller.reverse(); // Scale back down
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Interactive Animations')),
      body: Center(
        child: GestureDetector(
          onTapDown: (_) => _onTapDown(),
          onTapUp: (_) => _onTapUp(),
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: ElevatedButton(
              onPressed: () {},
              child: Text('Tap Me'),
            ),
          ),
        ),
      ),
    );
  }
}



class ColorChangeAnimationPage extends StatefulWidget {
  @override
  _ColorChangeAnimationPageState createState() => _ColorChangeAnimationPageState();
}

class _ColorChangeAnimationPageState extends State<ColorChangeAnimationPage> {
  bool _isBlue = true;

  void _toggleColor() {
    setState(() {
      _isBlue = !_isBlue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Implicit Animations')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: Duration(seconds: 1),
              width: 100,
              height: 100,
              color: _isBlue ? Colors.blue : Colors.red,
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _toggleColor,
              child: Text('Change Color'),
            ),
          ],
        ),
      ),
    );
  }
}