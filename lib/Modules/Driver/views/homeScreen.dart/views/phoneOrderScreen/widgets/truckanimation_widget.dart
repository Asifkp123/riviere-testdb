import 'package:flutter/material.dart';

class TruckAnimationWidget extends StatefulWidget {
  const TruckAnimationWidget({Key? key}) : super(key: key);

  @override
  State<TruckAnimationWidget> createState() => _TruckAnimationWidgetState();
}

class _TruckAnimationWidgetState extends State<TruckAnimationWidget>
    with SingleTickerProviderStateMixin {
  bool _showAvatars = false;
  late AnimationController _animationController;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();
    _initializeAnimation();
  }

  void _initializeAnimation() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Delay showing avatars
    Future.delayed(const Duration(seconds: 7), () {
      if (!_isDisposed) {
        setState(() {
          _showAvatars = true;
        });
        _animationController.repeat(reverse: true);
      }
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    _animationController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Ensure images are precached
    precacheImage(
        const AssetImage("assets/images/truck_gif-ezgif.com-loop-count.gif"),
        context);
    precacheImage(
        const AssetImage(
            // "assets/images/riveratruckcount_1-ezgif.com-loop-count.gif"
            "assets/images/riveratruckcount_1-ezgif.com-gif-to-webp-converter.webp"
        ),
        context);
  }

  Widget _buildAvatarItem() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              // "assets/images/riveratruckcount_1-ezgif.com-loop-count.gif",
              "assets/images/riveratruckcount_1-ezgif.com-gif-to-webp-converter.webp",
              width: 40,
              height: 40,
              fit: BoxFit.cover,
              gaplessPlayback: true, // Prevents flickering
            ),
            const Text(
              "200\nTotal",
              style: TextStyle(
                color: Colors.white,
                fontSize: 8,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            "assets/images/truck_gif-ezgif.com-loop-count.gif",
            gaplessPlayback: true, // Prevents flickering
          ),
          if (_showAvatars)
            Positioned(
              bottom: 88,
              left: 18,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  4,
                  (index) => _buildAvatarItem(),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
