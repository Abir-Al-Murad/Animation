# Complete Flutter Animation Guide 🎬

## Table of Contents
1. [Animation Basics - How it Works](#animation-basics)
2. [Types of Animations](#types-of-animations)
3. [Implicit Animations (Easy)](#implicit-animations)
4. [Explicit Animations (Powerful)](#explicit-animations)
5. [Advanced Animations](#advanced-animations)
6. [Custom Animations](#custom-animations)
7. [Page Transitions](#page-transitions)
8. [Best Practices](#best-practices)

---

## 1. Animation Basics - How it Works

### What is Animation?
Animation = **Changing values over time**

```
Time:     0s -------- 0.5s -------- 1s
Position: 0   ------> 50   ------> 100
```

### The Animation Loop (60 FPS)

Flutter redraws the screen **60 times per second** (every ~16ms)

```
Frame 1  →  Frame 2  →  Frame 3  →  ... →  Frame 60
0%           1.67%        3.33%            100%
```

### Core Concepts

**1. AnimationController** - Timeline controller
- Controls animation duration
- Start, stop, reverse, repeat
- Generates values from 0.0 to 1.0

**2. Tween** - Value range
- Maps 0.0-1.0 to your desired range
- Example: Tween(begin: 0, end: 100)

**3. Curve** - Animation speed pattern
- Linear, ease-in, bounce, etc.
- Makes animation feel natural

### Simple Mental Model

```
AnimationController (0.0 → 1.0)
         ↓
      Tween (0 → 100)
         ↓
       Curve (ease-in-out)
         ↓
    Widget updates
```

---

## 2. Types of Animations

### A. Implicit Animations (Easy) ⭐
- Built-in widgets
- Automatic animation
- Just change the value
- Examples: `AnimatedContainer`, `AnimatedOpacity`

### B. Explicit Animations (Powerful) 🔥
- Full control
- Use AnimationController
- More complex
- Examples: `FadeTransition`, `SlideTransition`

### C. Hero Animations (Page Transitions)
- Smooth transitions between screens
- Shared element animation

### D. Physics-Based Animations
- Natural movement
- Spring, gravity effects

---

## 3. Implicit Animations (Easy)

### AnimatedContainer

**What changes:** Size, color, padding, border, alignment, etc.

```dart
// Before animation
Container(
  width: 100,
  height: 100,
  color: Colors.blue,
)

// After animation (animated automatically!)
AnimatedContainer(
  duration: Duration(seconds: 1),
  width: 200,        // Just change the value
  height: 200,
  color: Colors.red,
  curve: Curves.easeInOut,
)
```

### Common Implicit Animation Widgets

| Widget | Animates |
|--------|----------|
| `AnimatedContainer` | Size, color, padding, border, etc. |
| `AnimatedOpacity` | Opacity (fade in/out) |
| `AnimatedAlign` | Position/alignment |
| `AnimatedPositioned` | Position (in Stack) |
| `AnimatedPadding` | Padding |
| `AnimatedDefaultTextStyle` | Text style |
| `AnimatedPhysicalModel` | Elevation, shadow |
| `AnimatedCrossFade` | Switch between two widgets |
| `AnimatedSwitcher` | Replace widgets with animation |

### When to Use
- ✅ Simple property changes
- ✅ One-off animations
- ✅ Quick prototypes
- ❌ Complex choreography
- ❌ Need precise control

---

## 4. Explicit Animations (Powerful)

### The Three Parts

**1. AnimationController** - The engine
```dart
AnimationController(
  duration: Duration(seconds: 2),
  vsync: this,  // Prevents offscreen animation
)
```

**2. Tween** - The range
```dart
Tween<double>(begin: 0, end: 300)
```

**3. Animation** - The combination
```dart
Animation<double> animation = Tween<double>(
  begin: 0,
  end: 300,
).animate(controller);
```

### Basic Structure

```dart
class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> 
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    
    // Create controller
    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    );
    
    // Create animation
    _animation = Tween<double>(
      begin: 0,
      end: 300,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
    
    // Start animation
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: _animation.value,
          height: _animation.value,
          color: Colors.blue,
        );
      },
    );
  }
}
```

### Animation Control Methods

```dart
controller.forward();       // Play forward
controller.reverse();       // Play backward
controller.repeat();        // Loop forever
controller.reset();         // Go back to start
controller.stop();          // Pause
controller.animateTo(0.5);  // Go to 50%
```

### Curves (Animation Speed Patterns)

```dart
Curves.linear           // ————————————  Constant speed
Curves.easeIn           // ___——————————  Slow start, fast end
Curves.easeOut          // ————————___    Fast start, slow end
Curves.easeInOut        // ___————___     Slow-fast-slow
Curves.bounceOut        // ———⬆️⬇️⬆️⬇️      Bouncy
Curves.elasticOut       // ———⚡️⚡️⚡️       Springy
Curves.fastOutSlowIn    // ————___         Material Design
```

### Common Transition Widgets

```dart
// Fade
FadeTransition(
  opacity: animation,
  child: child,
)

// Slide
SlideTransition(
  position: animation,
  child: child,
)

// Scale
ScaleTransition(
  scale: animation,
  child: child,
)

// Rotate
RotationTransition(
  turns: animation,
  child: child,
)
```

---

## 5. Advanced Animations

### A. Staggered Animations

Multiple animations with different timings

```dart
// Animation 1: 0.0 → 0.3
// Animation 2: 0.3 → 0.6
// Animation 3: 0.6 → 1.0

Interval(0.0, 0.3, curve: Curves.ease)
Interval(0.3, 0.6, curve: Curves.ease)
Interval(0.6, 1.0, curve: Curves.ease)
```

### B. Chained Animations

One animation triggers another

```dart
controller1.forward().then((_) {
  controller2.forward().then((_) {
    controller3.forward();
  });
});
```

### C. Simultaneous Animations

Multiple properties at once

```dart
// Size + Color + Rotation at same time
AnimatedBuilder(
  animation: controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _rotationAnimation.value,
      child: Container(
        width: _sizeAnimation.value,
        height: _sizeAnimation.value,
        color: _colorAnimation.value,
      ),
    );
  },
)
```

### D. Physics Animations

Natural motion with springs

```dart
final spring = SpringDescription(
  mass: 1,
  stiffness: 100,
  damping: 10,
);

controller.animateWith(
  SpringSimulation(spring, 0, 1, 0),
);
```

---

## 6. Custom Animations

### Custom Painter Animation

Draw anything and animate it

```dart
class MyPainter extends CustomPainter {
  final double progress;
  
  MyPainter(this.progress);
  
  @override
  void paint(Canvas canvas, Size size) {
    // Draw based on progress (0.0 to 1.0)
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 2;
    
    canvas.drawCircle(
      Offset(size.width * progress, size.height / 2),
      20,
      paint,
    );
  }
  
  @override
  bool shouldRepaint(MyPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
```

### Animated Gradient

```dart
AnimatedContainer(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      colors: [_color1, _color2],
    ),
  ),
)
```

---

## 7. Page Transitions

### Custom Page Route

```dart
class FadeRoute extends PageRouteBuilder {
  final Widget page;
  
  FadeRoute({required this.page})
      : super(
          pageBuilder: (context, animation, secondaryAnimation) => page,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
        );
}

// Usage
Navigator.push(context, FadeRoute(page: NextScreen()));
```

### Hero Animation

```dart
// Screen 1
Hero(
  tag: 'imageHero',
  child: Image.network(url),
)

// Screen 2
Hero(
  tag: 'imageHero',  // Same tag!
  child: Image.network(url),
)
```

---

## 8. Best Practices

### Performance

✅ **DO:**
- Use `const` constructors
- Use `AnimatedBuilder` instead of `setState`
- Dispose controllers in `dispose()`
- Use `RepaintBoundary` for complex animations
- Keep animations under 300ms for UI feedback

❌ **DON'T:**
- Animate during build
- Create controllers in build()
- Forget to dispose controllers
- Animate everything at once

### Duration Guidelines

- **Micro-interactions:** 100-200ms (button tap)
- **UI changes:** 200-400ms (card expand)
- **Page transitions:** 300-500ms (screen navigation)
- **Large movements:** 500-800ms (drawer open)
- **Attention-grabbing:** 800-1200ms (onboarding)

### Curves Guidelines

- **UI feedback:** `Curves.easeOut` (fast response)
- **Entering screen:** `Curves.easeOut` (energetic)
- **Leaving screen:** `Curves.easeIn` (subtle)
- **Material Design:** `Curves.fastOutSlowIn`
- **Fun effects:** `Curves.bounceOut`, `Curves.elasticOut`

### Common Patterns

**1. Fade In on Load**
```dart
AnimatedOpacity(
  opacity: _visible ? 1.0 : 0.0,
  duration: Duration(milliseconds: 500),
  child: widget,
)
```

**2. Scale Button on Tap**
```dart
AnimatedScale(
  scale: _pressed ? 0.95 : 1.0,
  duration: Duration(milliseconds: 100),
  child: button,
)
```

**3. Slide In from Bottom**
```dart
AnimatedSlide(
  offset: _show ? Offset.zero : Offset(0, 1),
  duration: Duration(milliseconds: 300),
  child: widget,
)
```

**4. Loading Spinner**
```dart
RotationTransition(
  turns: Tween(begin: 0.0, end: 1.0).animate(
    controller..repeat(),
  ),
  child: Icon(Icons.sync),
)
```

---

## Animation Checklist

Before adding animation, ask:

- [ ] Does it improve UX or just look cool?
- [ ] Is the duration appropriate?
- [ ] Does it work on slow devices?
- [ ] Can users disable it (accessibility)?
- [ ] Is the curve natural?
- [ ] Does it guide user attention?

---

## Quick Reference

### Implicit vs Explicit

| Feature | Implicit | Explicit |
|---------|----------|----------|
| Ease of use | ⭐⭐⭐⭐⭐ | ⭐⭐ |
| Control | ⭐⭐ | ⭐⭐⭐⭐⭐ |
| Code lines | Few | Many |
| Use case | Simple | Complex |

### Animation Decision Tree

```
Need animation?
├─ Simple property change → Implicit (AnimatedContainer)
├─ Fade in/out → AnimatedOpacity
├─ Page transition → PageRouteBuilder or Hero
├─ Complex choreography → Explicit (AnimationController)
├─ Physics-based → SpringSimulation
└─ Custom drawing → CustomPainter + Animation
```

---

## Summary

**Animations make your app feel:**
- 🎯 Responsive (immediate feedback)
- 🎨 Polished (professional quality)
- 📍 Oriented (user knows where they are)
- ✨ Delightful (enjoyable to use)

**Remember:**
- Start with implicit animations
- Use explicit for complex cases
- Keep durations short
- Test on real devices
- Less is often more

**Golden Rule:**
> Animation should serve the user experience, not your ego.