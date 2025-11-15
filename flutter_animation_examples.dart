import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() => runApp(AnimationDemoApp());

class AnimationDemoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Animation Examples',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: AnimationHomePage(),
    );
  }
}

class AnimationHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Animations')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildButton(context, 'Implicit Animations', ImplicitAnimationsPage()),
          _buildButton(context, 'Explicit Animations', ExplicitAnimationsPage()),
          _buildButton(context, 'Hero Animation', HeroAnimationPage()),
          _buildButton(context, 'Staggered Animation', StaggeredAnimationPage()),
          _buildButton(context, 'Custom Painter Animation', CustomPainterPage()),
          _buildButton(context, 'Real World Examples', RealWorldPage()),
        ],
      ),
    );
  }

  Widget _buildButton(BuildContext context, String title, Widget page) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        ),
        child: Text(title),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}

// ==================== 1. IMPLICIT ANIMATIONS ====================

class ImplicitAnimationsPage extends StatefulWidget {
  @override
  _ImplicitAnimationsPageState createState() => _ImplicitAnimationsPageState();
}

class _ImplicitAnimationsPageState extends State<ImplicitAnimationsPage> {
  bool _isExpanded = false;
  double _opacity = 1.0;
  Alignment _alignment = Alignment.topLeft;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Implicit Animations')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. AnimatedContainer
            Text('1. AnimatedContainer', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            AnimatedContainer(
              duration: Duration(seconds: 1),
              curve: Curves.easeInOut,
              width: _isExpanded ? 200 : 100,
              height: _isExpanded ? 200 : 100,
              color: _isExpanded ? Colors.blue : Colors.red,
              child: Center(
                child: Text(
                  _isExpanded ? 'Big' : 'Small',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _isExpanded = !_isExpanded),
              child: Text('Toggle Size & Color'),
            ),
            
            SizedBox(height: 32),
            
            // 2. AnimatedOpacity
            Text('2. AnimatedOpacity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            AnimatedOpacity(
              opacity: _opacity,
              duration: Duration(milliseconds: 500),
              child: Container(
                width: 150,
                height: 150,
                color: Colors.green,
                child: Center(child: Text('Fade Me')),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() => _opacity = _opacity == 1.0 ? 0.0 : 1.0),
              child: Text('Toggle Opacity'),
            ),
            
            SizedBox(height: 32),
            
            // 3. AnimatedAlign
            Text('3. AnimatedAlign', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Container(
              height: 200,
              color: Colors.grey[300],
              child: AnimatedAlign(
                alignment: _alignment,
                duration: Duration(milliseconds: 500),
                curve: Curves.easeInOut,
                child: Container(
                  width: 50,
                  height: 50,
                  color: Colors.orange,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => setState(() {
                _alignment = _alignment == Alignment.topLeft
                    ? Alignment.bottomRight
                    : Alignment.topLeft;
              }),
              child: Text('Move Box'),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 2. EXPLICIT ANIMATIONS ====================

class ExplicitAnimationsPage extends StatefulWidget {
  @override
  _ExplicitAnimationsPageState createState() => _ExplicitAnimationsPageState();
}

class _ExplicitAnimationsPageState extends State<ExplicitAnimationsPage>
    with TickerProviderStateMixin {
  
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;
  
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    
    // Fade
    _fadeController = AnimationController(
      duration: Duration(milliseconds: 1000),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );
    
    // Slide
    _slideController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    );
    _slideAnimation = Tween<Offset>(
      begin: Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOut));
    
    // Scale
    _scaleController = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );
    
    // Rotate
    _rotateController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    _rotateAnimation = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.linear),
    );
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Explicit Animations')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Fade
            Text('1. FadeTransition', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                width: 150,
                height: 100,
                color: Colors.blue,
                child: Center(child: Text('Fade In', style: TextStyle(color: Colors.white))),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _fadeController.forward(),
                  child: Text('Fade In'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _fadeController.reverse(),
                  child: Text('Fade Out'),
                ),
              ],
            ),
            
            SizedBox(height: 32),
            
            // 2. Slide
            Text('2. SlideTransition', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SlideTransition(
              position: _slideAnimation,
              child: Container(
                width: 150,
                height: 100,
                color: Colors.green,
                child: Center(child: Text('Slide In', style: TextStyle(color: Colors.white))),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _slideController.forward(),
                  child: Text('Slide In'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _slideController.reverse(),
                  child: Text('Slide Out'),
                ),
              ],
            ),
            
            SizedBox(height: 32),
            
            // 3. Scale
            Text('3. ScaleTransition', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ScaleTransition(
              scale: _scaleAnimation,
              child: Container(
                width: 150,
                height: 100,
                color: Colors.orange,
                child: Center(child: Text('Pop!', style: TextStyle(color: Colors.white))),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _scaleController.forward(),
                  child: Text('Pop In'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _scaleController.reverse(),
                  child: Text('Pop Out'),
                ),
              ],
            ),
            
            SizedBox(height: 32),
            
            // 4. Rotate
            Text('4. RotationTransition', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            AnimatedBuilder(
              animation: _rotateAnimation,
              builder: (context, child) {
                return Transform.rotate(
                  angle: _rotateAnimation.value,
                  child: Container(
                    width: 100,
                    height: 100,
                    color: Colors.purple,
                    child: Center(child: Text('Spin', style: TextStyle(color: Colors.white))),
                  ),
                );
              },
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _rotateController.forward(),
                  child: Text('Spin'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _rotateController.repeat(),
                  child: Text('Loop'),
                ),
                SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () => _rotateController.stop(),
                  child: Text('Stop'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== 3. HERO ANIMATION ====================

class HeroAnimationPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hero Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Tap the image to see Hero animation'),
            SizedBox(height: 32),
            GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HeroDetailPage()),
              ),
              child: Hero(
                tag: 'hero-image',
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(Icons.image, size: 80, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail')),
      body: Center(
        child: Hero(
          tag: 'hero-image',
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.image, size: 150, color: Colors.white),
          ),
        ),
      ),
    );
  }
}

// ==================== 4. STAGGERED ANIMATION ====================

class StaggeredAnimationPage extends StatefulWidget {
  @override
  _StaggeredAnimationPageState createState() => _StaggeredAnimationPageState();
}

class _StaggeredAnimationPageState extends State<StaggeredAnimationPage>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late Animation<double> _opacity1;
  late Animation<double> _opacity2;
  late Animation<double> _opacity3;

  @override
  void initState() {
    super.initState();
    
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    // Staggered: Each starts at different time
    _opacity1 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.0, 0.3, curve: Curves.easeIn),
      ),
    );
    
    _opacity2 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.3, 0.6, curve: Curves.easeIn),
      ),
    );
    
    _opacity3 = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Staggered Animation')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FadeTransition(
              opacity: _opacity1,
              child: _buildBox('First', Colors.red),
            ),
            SizedBox(height: 16),
            FadeTransition(
              opacity: _opacity2,
              child: _buildBox('Second', Colors.green),
            ),
            SizedBox(height: 16),
            FadeTransition(
              opacity: _opacity3,
              child: _buildBox('Third', Colors.blue),
            ),
            SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                _controller.reset();
                _controller.forward();
              },
              child: Text('Play Staggered'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBox(String text, Color color) {
    return Container(
      width: 200,
      height: 80,
      color: color,
      child: Center(
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 20)),
      ),
    );
  }
}

// ==================== 5. CUSTOM PAINTER ====================

class CustomPainterPage extends StatefulWidget {
  @override
  _CustomPainterPageState createState() => _CustomPainterPageState();
}

class _CustomPainterPageState extends State<CustomPainterPage>
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Custom Painter Animation')),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              size: Size(300, 300),
              painter: CirclePainter(_controller.value),
            );
          },
        ),
      ),
    );
  }
}

class CirclePainter extends CustomPainter {
  final double progress;

  CirclePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * progress;

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(CirclePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

// ==================== 6. REAL WORLD EXAMPLES ====================

class RealWorldPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Real World Examples')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          _buildExample(context, 'Loading Button', LoadingButtonExample()),
          _buildExample(context, 'Like Animation', LikeAnimationExample()),
          _buildExample(context, 'Card Flip', CardFlipExample()),
          _buildExample(context, 'Shimmer Loading', ShimmerExample()),
        ],
      ),
    );
  }

  Widget _buildExample(BuildContext context, String title, Widget page) {
    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        trailing: Icon(Icons.arrow_forward_ios),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        ),
      ),
    );
  }
}

// Loading Button
class LoadingButtonExample extends StatefulWidget {
  @override
  _LoadingButtonExampleState createState() => _LoadingButtonExampleState();
}

class _LoadingButtonExampleState extends State<LoadingButtonExample> {
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Loading Button')),
      body: Center(
        child: AnimatedContainer(
          duration: Duration(milliseconds: 300),
          width: _isLoading ? 60 : 200,
          height: 60,
          child: ElevatedButton(
            onPressed: _isLoading ? null : _handlePress,
            child: _isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text('Submit'),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(_isLoading ? 30 : 8),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handlePress() async {
    setState(() => _isLoading = true);
    await Future.delayed(Duration(seconds: 2));
    setState(() => _isLoading = false);
  }
}

// Like Animation
class LikeAnimationExample extends StatefulWidget {
  @override
  _LikeAnimationExampleState createState() => _LikeAnimationExampleState();
}

class _LikeAnimationExampleState extends State<LikeAnimationExample>
    with SingleTickerProviderStateMixin {
  bool _isLiked = false;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 400),
      vsync: this,
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.5), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 1.5, end: 1.0), weight: 50),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Like Animation')),
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: IconButton(
            icon: Icon(
              _isLiked ? Icons.favorite : Icons.favorite_border,
              size: 80,
            ),
            color: _isLiked ? Colors.red : Colors.grey,
            onPressed: () {
              setState(() => _isLiked = !_isLiked);
              _controller.forward(from: 0);
            },
          ),
        ),
      ),
    );
  }
}

// Card Flip
class CardFlipExample extends StatefulWidget {
  @override
  _CardFlipExampleState createState() => _CardFlipExampleState();
}

class _CardFlipExampleState extends State<CardFlipExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _showFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Card Flip')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            if (_showFront) {
              _controller.forward();
            } else {
              _controller.reverse();
            }
            setState(() => _showFront = !_showFront);
          },
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final angle = _controller.value * math.pi;
              final transform = Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(angle);

              return Transform(
                transform: transform,
                alignment: Alignment.center,
                child: angle <= math.pi / 2
                    ? _buildCard('Front', Colors.blue)
                    : Transform(
                        transform: Matrix4.identity()..rotateY(math.pi),
                        alignment: Alignment.center,
                        child: _buildCard('Back', Colors.red),
                      ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String text, Color color) {
    return Container(
      width: 200,
      height: 300,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}

// Shimmer Loading
class ShimmerExample extends StatefulWidget {
  @override
  _ShimmerExampleState createState() => _ShimmerExampleState();
}

class _ShimmerExampleState extends State<ShimmerExample>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Shimmer Loading')),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Container(
                margin: EdgeInsets.only(bottom: 16),
                child: Row(
                  children: [
                    _buildShimmer(60, 60, true),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildShimmer(double.infinity, 16, false),
                          SizedBox(height: 8),
                          _buildShimmer(200, 16, false),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildShimmer(double width, double height, bool isCircle) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-1.0 - _controller.value * 2, 0),
          end: Alignment(1.0 - _controller.value * 2, 0),
          colors: [
            Colors.grey[300]!,
            Colors.grey[100]!,
            Colors.grey[300]!,
          ],
        ),
        borderRadius: isCircle
            ? BorderRadius.circular(height / 2)
            : BorderRadius.circular(4),
      ),
    );
  }
}