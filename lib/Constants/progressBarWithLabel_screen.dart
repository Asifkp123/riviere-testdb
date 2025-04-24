import 'package:flutter/material.dart';

class MultiSegmentLinearIndicatorCustom extends StatefulWidget {
  final double width;
  final double lineHeight;
  final Radius barRadius;
  final bool animation;
  final int animationDuration;
  final Curve curve;
  final bool animateFromLastPercent;
  final List<SegmentLinearIndicatorCustom> segments;
  final bool showPercentages;

  const MultiSegmentLinearIndicatorCustom({
    super.key,
    required this.width,
    required this.lineHeight,
    required this.barRadius,
    this.animation = true,
    this.animationDuration = 1000,
    this.curve = Curves.easeInOut,
    this.animateFromLastPercent = false,
    required this.segments,
    this.showPercentages = true,
  });

  @override
  State<MultiSegmentLinearIndicatorCustom> createState() =>
      _MultiSegmentLinearIndicatorCustomState();
}

class _MultiSegmentLinearIndicatorCustomState
    extends State<MultiSegmentLinearIndicatorCustom> {
  late List<double> animatedPercents;

  @override
  void initState() {
    super.initState();
    animatedPercents = List.filled(widget.segments.length, 0.0);

    // Delay to let the widget build before triggering animation
    Future.delayed(Duration(milliseconds: 100), () {
      setState(() {
        for (int i = 0; i < widget.segments.length; i++) {
          animatedPercents[i] = widget.segments[i].percent;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        SizedBox(
          width: widget.width,
          height: widget.lineHeight,
          child: ClipRRect(
            borderRadius: BorderRadius.all(widget.barRadius),
            child: Row(
              children: _buildSegments(),
            ),
          ),
        ),
        if (widget.showPercentages)
          Positioned(
            top: 1,
            child: SizedBox(
              width: widget.width,
              height: 20,
              child: _buildPercentageLabels(),
            ),
          ),

      ],
    );
  }

  List<Widget> _buildSegments() {
    List<Widget> segmentWidgets = [];

    for (int i = 0; i < widget.segments.length; i++) {
      final segment = widget.segments[i];
      final animatedPercent = animatedPercents[i];

      segmentWidgets.add(
        AnimatedContainer(

          duration:
          Duration(milliseconds: widget.animation ? widget.animationDuration : 0),
          curve: widget.curve,
          width: widget.width * animatedPercent,
          height: widget.lineHeight,
          color: segment.color,
        ),
      );
    }

    return segmentWidgets;
  }

  Widget _buildPercentageLabels() {
    return Stack(
      alignment: Alignment.center,
        children: _buildPercentagePositions());
  }

  List<Widget> _buildPercentagePositions() {
    List<Widget> percentLabels = [];
    double currentPosition = 0;

    for (int i = 0; i < widget.segments.length; i++) {
      final segment = widget.segments[i];
      final segmentWidth = widget.width * segment.percent;

      percentLabels.add(
        Positioned(
          top: 0,
          left: currentPosition,
          width: segmentWidth,
          height: 20,
          child: Center(
            child: Text(
              '${(segment.percent * 100).toInt()}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 12,
                color: Colors.white, // Consider changing based on background color
              ),
              overflow: TextOverflow.visible,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );

      currentPosition += segmentWidth;
    }

    return percentLabels;
  }

}


class SegmentLinearIndicatorCustom {
  final double percent;
  final Color color;

  SegmentLinearIndicatorCustom({
    required this.percent,
    required this.color,
  });
}

