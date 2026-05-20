import 'package:flutter/material.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';
import 'myColors.dart';

// Define your app color
const Color blue4E98 = Color(0xFF4E9EFF);

class ComingSoonScreen extends StatefulWidget {
  const ComingSoonScreen({super.key});

  @override
  State<ComingSoonScreen> createState() => _ComingSoonScreenState();
}

class _ComingSoonScreenState extends State<ComingSoonScreen>
    with TickerProviderStateMixin {
  late AnimationController _floatingController;
  late AnimationController _rotationController;

  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _floatingController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {});
  }

  @override
  void dispose() {
    _floatingController.dispose();
    _rotationController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: Colors.white,
      color: whiteF4F4,
      child: Stack(
        children: [
          // Animated background shapes
          ...List.generate(3, (index) {
            return AnimatedBuilder(
              animation: _rotationController,
              builder: (context, child) {
                return Positioned(
                  top: [40, 200, 120][index].toDouble(),
                  left: [20, MediaQuery.of(context).size.width - 60, 15][index]
                      .toDouble(),
                  child: Transform.rotate(
                    angle: _rotationController.value * 6.28 + index,
                    child: Container(
                      width: [50, 35, 55][index].toDouble(),
                      height: [50, 35, 55][index].toDouble(),
                      decoration: BoxDecoration(
                        color: blue4E98.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(
                            [25, 12, 18][index].toDouble()),
                      ),
                    ),
                  ),
                );
              },
            );
          }),

          // Main content
          Center(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Animated Illustration
                    AnimatedBuilder(
                      animation: _floatingController,
                      builder: (context, child) {
                        return Transform.translate(
                          offset: Offset(0, -12 * _floatingController.value),
                          child: _buildRocketIllustration(),
                        );
                      },
                    ),

                    const SizedBox(height: 24),

                    // Title
                    Text(
                      'Coming Soon',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey.shade500,
                        letterSpacing: -0.5,
                        height: 1.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Subtitle
                    Text(
                      'Stay tuned for updates!',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: Colors.grey[500],
                        fontWeight: FontWeight.w300,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRocketIllustration() {
    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Multiple glow layers for depth
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  blue4E98.withOpacity(0.2),
                  blue4E98.withOpacity(0.1),
                  blue4E98.withOpacity(0.05),
                  Colors.transparent,
                ],
              ),
            ),
          ),
          // Rocket body with shadow
          CustomPaint(
            size: const Size(150, 150),
            painter: PremiumRocketPainter(),
          ),
        ],
      ),
    );
  }
}

class PremiumRocketPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Advanced shadow with blur
    paint.color = Colors.black.withOpacity(0.1);
    paint.maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.9),
        width: 70,
        height: 12,
      ),
      paint,
    );
    paint.maskFilter = null;

    // Rocket body with gradient
    final rocketRect = RRect.fromRectAndCorners(
      Rect.fromPoints(
        Offset(size.width * 0.35, size.height * 0.3),
        Offset(size.width * 0.65, size.height * 0.7),
      ),
      bottomLeft: const Radius.circular(8),
      bottomRight: const Radius.circular(8),
    );

    paint.shader = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        blue4E98,
        blue4E98.withOpacity(0.8),
        const Color(0xFF3D7FCC),
      ],
    ).createShader(rocketRect.outerRect);
    canvas.drawRRect(rocketRect, paint);
    paint.shader = null;

    // Rocket nose cone with gradient
    final nosePath = Path();
    nosePath.moveTo(size.width / 2, size.height * 0.15);
    nosePath.lineTo(size.width * 0.35, size.height * 0.3);
    nosePath.lineTo(size.width * 0.65, size.height * 0.3);
    nosePath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFF5BADFF),
        blue4E98,
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.35, size.height * 0.15),
      Offset(size.width * 0.65, size.height * 0.3),
    ));
    canvas.drawPath(nosePath, paint);
    paint.shader = null;

    // Window outer ring with gradient
    paint.shader = LinearGradient(
      colors: [
        Colors.white,
        Colors.grey[200]!,
      ],
    ).createShader(Rect.fromCircle(
      center: Offset(size.width / 2, size.height * 0.48),
      radius: 24,
    ));
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.48),
      24,
      paint,
    );
    paint.shader = null;

    // Window glass with reflection
    paint.shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFF87CEEB),
        Color(0xFF4A90E2),
      ],
    ).createShader(Rect.fromCircle(
      center: Offset(size.width / 2, size.height * 0.48),
      radius: 18,
    ));
    canvas.drawCircle(
      Offset(size.width / 2, size.height * 0.48),
      18,
      paint,
    );
    paint.shader = null;

    // Glass highlight
    paint.color = Colors.white.withOpacity(0.4);
    canvas.drawCircle(
      Offset(size.width / 2 - 6, size.height * 0.48 - 6),
      8,
      paint,
    );

    // Left fin with gradient
    final leftFinPath = Path();
    leftFinPath.moveTo(size.width * 0.35, size.height * 0.45);
    leftFinPath.lineTo(size.width * 0.22, size.height * 0.68);
    leftFinPath.lineTo(size.width * 0.35, size.height * 0.65);
    leftFinPath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topRight,
      end: Alignment.bottomLeft,
      colors: [
        Color(0xFFFF6B9D),
        Color(0xFFFF4081),
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.22, size.height * 0.45),
      Offset(size.width * 0.35, size.height * 0.68),
    ));
    canvas.drawPath(leftFinPath, paint);
    paint.shader = null;

    // Left fin shadow
    paint.color = Colors.black.withOpacity(0.15);
    final leftFinShadow = Path();
    leftFinShadow.moveTo(size.width * 0.35, size.height * 0.5);
    leftFinShadow.lineTo(size.width * 0.26, size.height * 0.68);
    leftFinShadow.lineTo(size.width * 0.35, size.height * 0.65);
    leftFinShadow.close();
    canvas.drawPath(leftFinShadow, paint);

    // Right fin with gradient
    final rightFinPath = Path();
    rightFinPath.moveTo(size.width * 0.65, size.height * 0.45);
    rightFinPath.lineTo(size.width * 0.78, size.height * 0.68);
    rightFinPath.lineTo(size.width * 0.65, size.height * 0.65);
    rightFinPath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        Color(0xFFFF6B9D),
        Color(0xFFFF4081),
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.65, size.height * 0.45),
      Offset(size.width * 0.78, size.height * 0.68),
    ));
    canvas.drawPath(rightFinPath, paint);
    paint.shader = null;

    // Right fin shadow
    paint.color = Colors.black.withOpacity(0.15);
    final rightFinShadow = Path();
    rightFinShadow.moveTo(size.width * 0.65, size.height * 0.5);
    rightFinShadow.lineTo(size.width * 0.74, size.height * 0.68);
    rightFinShadow.lineTo(size.width * 0.65, size.height * 0.65);
    rightFinShadow.close();
    canvas.drawPath(rightFinShadow, paint);

    // Decorative stripes
    paint.shader = null;
    paint.color = Colors.white.withOpacity(0.3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromPoints(
          Offset(size.width * 0.37, size.height * 0.38),
          Offset(size.width * 0.63, size.height * 0.4),
        ),
        const Radius.circular(2),
      ),
      paint,
    );

    // Left flame with gradient
    final leftFlamePath = Path();
    leftFlamePath.moveTo(size.width * 0.4, size.height * 0.7);
    leftFlamePath.quadraticBezierTo(
      size.width * 0.35,
      size.height * 0.78,
      size.width * 0.38,
      size.height * 0.82,
    );
    leftFlamePath.quadraticBezierTo(
      size.width * 0.4,
      size.height * 0.78,
      size.width * 0.42,
      size.height * 0.73,
    );
    leftFlamePath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFFFD93D),
        Color(0xFFFF6B6B),
        Color(0xFFFF4757),
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.35, size.height * 0.7),
      Offset(size.width * 0.42, size.height * 0.82),
    ));
    canvas.drawPath(leftFlamePath, paint);
    paint.shader = null;

    // Right flame with gradient
    final rightFlamePath = Path();
    rightFlamePath.moveTo(size.width * 0.6, size.height * 0.7);
    rightFlamePath.quadraticBezierTo(
      size.width * 0.65,
      size.height * 0.78,
      size.width * 0.62,
      size.height * 0.82,
    );
    rightFlamePath.quadraticBezierTo(
      size.width * 0.6,
      size.height * 0.78,
      size.width * 0.58,
      size.height * 0.73,
    );
    rightFlamePath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color(0xFFFFD93D),
        Color(0xFFFF6B6B),
        Color(0xFFFF4757),
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.58, size.height * 0.7),
      Offset(size.width * 0.65, size.height * 0.82),
    ));
    canvas.drawPath(rightFlamePath, paint);
    paint.shader = null;

    // Center flame with gradient (brightest)
    final centerFlamePath = Path();
    centerFlamePath.moveTo(size.width * 0.47, size.height * 0.7);
    centerFlamePath.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.86,
      size.width * 0.53,
      size.height * 0.7,
    );
    centerFlamePath.close();

    paint.shader = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Colors.white,
        Color(0xFFFFEB3B),
        Color(0xFFFFD93D),
        Color(0xFFFF6B6B),
      ],
    ).createShader(Rect.fromPoints(
      Offset(size.width * 0.47, size.height * 0.7),
      Offset(size.width * 0.53, size.height * 0.86),
    ));
    canvas.drawPath(centerFlamePath, paint);
    paint.shader = null;

    // Premium sparkle stars
    paint.color = const Color(0xFFFFD93D);
    _drawPremiumStar(
        canvas, Offset(size.width * 0.12, size.height * 0.2), 4, paint);
    _drawPremiumStar(
        canvas, Offset(size.width * 0.88, size.height * 0.3), 5, paint);

    paint.color = blue4E98.withOpacity(0.6);
    _drawPremiumStar(
        canvas, Offset(size.width * 0.18, size.height * 0.75), 3.5, paint);
    _drawPremiumStar(
        canvas, Offset(size.width * 0.85, size.height * 0.65), 4, paint);

    paint.color = const Color(0xFFFF6B9D).withOpacity(0.5);
    _drawPremiumStar(
        canvas, Offset(size.width * 0.9, size.height * 0.5), 3, paint);
  }

  void _drawPremiumStar(
      Canvas canvas, Offset center, double size, Paint paint) {
    final starPaint = Paint()
      ..color = paint.color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Draw 4-pointed star
    final starPath = Path();
    starPath.moveTo(center.dx, center.dy - size);
    starPath.lineTo(center.dx + size * 0.3, center.dy - size * 0.3);
    starPath.lineTo(center.dx + size, center.dy);
    starPath.lineTo(center.dx + size * 0.3, center.dy + size * 0.3);
    starPath.lineTo(center.dx, center.dy + size);
    starPath.lineTo(center.dx - size * 0.3, center.dy + size * 0.3);
    starPath.lineTo(center.dx - size, center.dy);
    starPath.lineTo(center.dx - size * 0.3, center.dy - size * 0.3);
    starPath.close();

    canvas.drawPath(starPath, starPaint);

    // Add center glow
    starPaint.color = Colors.white.withOpacity(0.8);
    canvas.drawCircle(center, size * 0.3, starPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
