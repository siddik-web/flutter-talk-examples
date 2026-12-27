import 'package:material_ui/material_ui.dart';
import 'package:haptic_feedback/haptic_feedback.dart';
import 'package:lottie/lottie.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => OnboardingScreen(),
        '/home': (context) => Scaffold(
              body: Center(child: Text('Welcome to the Home Screen!')),
            ),
      },
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  double _currentPage = 0.0;

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Welcome to the App',
      'description': 'Discover a world of possibilities with our app.',
      'animation': 'assets/animations/welcome.json',
    },
    {
      'title': 'Explore Features',
      'description': 'Unlock powerful tools to enhance your experience.',
      'animation': 'assets/animations/features.json',
    },
    {
      'title': 'Get Started',
      'description': 'Join now and start your journey with us!',
      'animation': 'assets/animations/get_started.json',
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0.0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 500),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _currentPage < 1
                    ? [Colors.blueAccent, Colors.purpleAccent]
                    : _currentPage < 2
                        ? [Colors.greenAccent, Colors.blueAccent]
                        : [Colors.orangeAccent, Colors.redAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          PageView.builder(
            controller: _pageController,
            itemCount: onboardingData.length,
            itemBuilder: (context, index) {
              return OnboardingPage(
                title: onboardingData[index]['title']!,
                description: onboardingData[index]['description']!,
                animation: onboardingData[index]['animation']!,
                isLastPage: index == onboardingData.length - 1,
                pageOffset: _currentPage - index,
                onNext: () async {
                  await Haptics.vibrate(HapticsType.light);
                  if (index < onboardingData.length - 1) {
                    _pageController.nextPage(
                      duration: Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    Navigator.pushReplacementNamed(context, '/home');
                  }
                },
              );
            },
          ),
          Positioned(
            bottom: 50,
            left: 0,
            right: 0,
            child: CustomPageIndicator(
              pageCount: onboardingData.length,
              currentPage: _currentPage,
            ),
          ),
          Positioned(
            top: 40,
            right: 20,
            child: TextButton(
              onPressed: () async {
                await Haptics.vibrate(HapticsType.medium);
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: Text(
                'Skip',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



class OnboardingPage extends StatelessWidget {
  final String title;
  final String description;
  final String animation;
  final bool isLastPage;
  final double pageOffset;
  final VoidCallback onNext;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.animation,
    required this.isLastPage,
    required this.pageOffset,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Transform.translate(
          offset: Offset(pageOffset * 50, 0), // Parallax effect
          child: LottieAnimationWidget(animation: animation),
        ),
        SizedBox(height: 40),
        AnimatedText(
          text: title,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        SizedBox(height: 20),
        AnimatedText(
          text: description,
          style: TextStyle(
            fontSize: 16,
            color: Colors.white.withValues(alpha: 0.8),
          ),
          delay: Duration(milliseconds: 200),
        ),
        SizedBox(height: 40),
        if (isLastPage)
          ScaleAnimationButton(
            text: 'Get Started',
            onPressed: onNext,
          ),
        if (!isLastPage)
          ElevatedButton(
            onPressed: onNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: Text(
              'Next',
              style: TextStyle(fontSize: 18, color: Colors.blueAccent),
            ),
          ),
      ],
    );
  }
}



class LottieAnimationWidget extends StatefulWidget {
  final String animation;

  LottieAnimationWidget({required this.animation});

  @override
  _LottieAnimationWidgetState createState() => _LottieAnimationWidgetState();
}

class _LottieAnimationWidgetState extends State<LottieAnimationWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(
      widget.animation,
      controller: _controller,
      height: MediaQuery.of(context).size.height * 0.3,
      fit: BoxFit.contain,
    );
  }
}



class AnimatedText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Duration delay;

  AnimatedText({required this.text, required this.style, this.delay = Duration.zero});

  @override
  _AnimatedTextState createState() => _AnimatedTextState();
}

class _AnimatedTextState extends State<AnimatedText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: Text(
        widget.text,
        style: widget.style,
        textAlign: TextAlign.center,
      ),
    );
  }
}



class ScaleAnimationButton extends StatefulWidget {
  final String text;
  final VoidCallback onPressed;

  ScaleAnimationButton({required this.text, required this.onPressed});

  @override
  _ScaleAnimationButtonState createState() => _ScaleAnimationButtonState();
}

class _ScaleAnimationButtonState extends State<ScaleAnimationButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: ElevatedButton(
        onPressed: () async {
          await Haptics.vibrate(HapticsType.selection);
          widget.onPressed();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          widget.text,
          style: TextStyle(fontSize: 18, color: Colors.blueAccent),
        ),
      ),
    );
  }
}



class CustomPageIndicator extends StatelessWidget {
  final int pageCount;
  final double currentPage;

  CustomPageIndicator({required this.pageCount, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: DotPainter(
        pageCount: pageCount,
        currentPage: currentPage,
      ),
      size: Size(pageCount * 30.0, 10.0),
    );
  }
}

class DotPainter extends CustomPainter {
  final int pageCount;
  final double currentPage;

  DotPainter({required this.pageCount, required this.currentPage});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white.withValues(alpha: 0.5);

    final activePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;

    for (int i = 0; i < pageCount; i++) {
      final isActive = i >= currentPage.floor() && i < currentPage.ceil() + 1;
      final t = currentPage - currentPage.floor();
      final scale = isActive ? (1 - t) * 0.4 + 0.8 : 0.6;

      canvas.drawCircle(
        Offset(i * 30.0 + 15, 5),
        isActive ? 5 * scale : 4,
        isActive ? activePaint : paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}