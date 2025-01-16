import 'package:flutter/material.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/notificationScreen/notificationScreen_CA.dart';


class NotificationBellWidgetLogInApp extends StatefulWidget {
  const NotificationBellWidgetLogInApp({Key? key}) : super(key: key);

  @override
  State<NotificationBellWidgetLogInApp> createState() => _NotificationBellWidgetLogInAppState();
}

class _NotificationBellWidgetLogInAppState extends State<NotificationBellWidgetLogInApp> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<double> _opacityAnimation; // New opacity animation

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    // Create the translation animation for the bell
    _animation = Tween<double>(
      begin: -0.05,
      end: 0.05,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Create the opacity animation for fading in and out
    _opacityAnimation = Tween<double>(
      begin: 0.0,  // Fully invisible
      end: 1.0,    // Fully visible
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // Repeat the animation
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>  NotificationScreenCA(),
          ),
        );
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Transform.translate(
            offset: Offset(_animation.value * 10, 0),  // Side-to-side movement
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 5),
              height: 26,
              child: Stack(
                children: [
                  Image.asset(
                    'assets/bellBottonHome.png',
                    width: 29,
                    height: 29,
                    fit: BoxFit.contain,
                  ),
                  // Apply opacity animation to the red notification container
                  Positioned(
                    top: -3,
                    child: FadeTransition(
                      opacity: _opacityAnimation,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        child: const Text(
                          '3',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
