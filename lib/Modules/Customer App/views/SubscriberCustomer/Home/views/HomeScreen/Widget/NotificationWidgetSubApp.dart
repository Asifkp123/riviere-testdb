import 'package:flutter/material.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Customer%20App/views/GuestCustomer/Views/Home%20Screen/View/notificationScreen/notificationScreen_CA.dart';

import 'package:provider/provider.dart';
import '../../../../../../Customer Controller/CustomerApp Controller.dart';

class NotificationBellWidgetSubApp extends StatefulWidget {
  final String customerId;
  const NotificationBellWidgetSubApp({Key? key, required this.customerId}) : super(key: key);

  @override
  State<NotificationBellWidgetSubApp> createState() => _NotificationBellWidgetSubAppState();
}

class _NotificationBellWidgetSubAppState extends State<NotificationBellWidgetSubApp> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late Animation<double> _opacityAnimation; // New opacity animation
  Stream<int>? _unreadCountStream;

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

    // Initialize notification count stream
    _initStream();
  }

  void _initStream() {
    if (widget.customerId.isEmpty) {
      _unreadCountStream = Stream.value(0);
    } else {
      _unreadCountStream = Provider.of<CustomerProvider>(context, listen: false)
          .getUnreadNotificationsCountForCustomer(widget.customerId);
    }
  }

  @override
  void didUpdateWidget(covariant NotificationBellWidgetSubApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.customerId != widget.customerId) {
      _initStream();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final customerProvider = Provider.of<CustomerProvider>(context, listen: false);

    return GestureDetector(
      onTap: () {
        if (widget.customerId.isNotEmpty) {
          customerProvider.markNotificationsAsViewedForCustomer(widget.customerId);
          customerProvider.fetchNotificationForCustomer();
        }
        callNext(NotificationScreenCA(), context);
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
                  StreamBuilder<int>(
                    stream: _unreadCountStream,
                    initialData: 0,
                    builder: (context, snapshot) {
                      int notViewedCount = snapshot.data ?? 0;
                      if (notViewedCount <= 0) return const SizedBox.shrink();
                      
                      return Positioned(
                        top: -3,
                        right: -2,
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
                            child: Text(
                              notViewedCount.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      );
                    }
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
