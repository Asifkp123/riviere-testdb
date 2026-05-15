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

    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        for (int i = 0; i < widget.segments.length; i++) {
          animatedPercents[i] = _normSegments[i].percent;
        }
      });
    });
  }

  List<SegmentLinearIndicatorCustom> get _normSegments {
    final total = widget.segments.fold<double>(
      0.0,
      (sum, s) => sum + s.percent,
    );

    if (total == 0) {
      return widget.segments.map((s) => s.copyWith(percent: 0)).toList();
    }

    return widget.segments
        .map((s) => s.copyWith(percent: s.percent / total))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final segs = _normSegments;

    return Stack(
      children: [
        SizedBox(
          width: widget.width,
          height: widget.lineHeight,
          child: ClipRRect(
            borderRadius: BorderRadius.all(widget.barRadius),
            child: Row(children: _buildSegments(segs)),
          ),
        ),
        if (widget.showPercentages)
          Positioned(
            top: 1,
            child: SizedBox(
              width: widget.width,
              height: 20,
              child: _buildPercentageLabels(segs),
            ),
          ),
      ],
    );
  }

  List<Widget> _buildSegments(List<SegmentLinearIndicatorCustom> segs) {
    return List.generate(segs.length, (i) {
      final segment = segs[i];
      double safeTarget = segment.percent.isNaN || segment.percent.isNegative
          ? 0.0
          : segment.percent;
      double safeAnimated =
          animatedPercents[i].isNaN || animatedPercents[i].isNegative
              ? 0.0
              : animatedPercents[i];
      final pct = safeAnimated.clamp(0.0, safeTarget);

      int flex = (pct * 1000).round();
      if (flex == 0) flex = 1;

      return Expanded(
        flex: flex,
        child: Container(
          height: widget.lineHeight,
          color: widget.segments[i].color,
        ),
      );
    });
  }

  Widget _buildPercentageLabels(List<SegmentLinearIndicatorCustom> segs) {
    return Stack(
      alignment: Alignment.center,
      children: _buildPercentagePositions(segs),
    );
  }

  List<Widget> _buildPercentagePositions(
      List<SegmentLinearIndicatorCustom> segs) {
    List<Widget> labels = [];
    double left = 0;

    for (final s in segs) {
      final segW = widget.width * s.percent;

      labels.add(Positioned(
        top: 0,
        left: left,
        width: segW,
        height: 20,
        child: Center(
          child: Text(
            s.originalCount != 0 ? '${(s.originalCount).round()}' : '',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.white,
            ),
            overflow: TextOverflow.visible,
          ),
        ),
      ));

      left += segW;
    }
    return labels;
  }
}

class SegmentLinearIndicatorCustom {
  final double percent;
  final double originalCount;
  final Color color;

  const SegmentLinearIndicatorCustom({
    required this.percent,
    required this.originalCount,
    required this.color,
  });

  SegmentLinearIndicatorCustom copyWith({
    double? percent,
    double? originalCount,
    Color? color,
  }) =>
      SegmentLinearIndicatorCustom(
        percent: percent ?? this.percent,
        originalCount: originalCount ?? this.originalCount,
        color: color ?? this.color,
      );
}
