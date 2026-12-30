import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/route_manager.dart';
import 'package:workforceclientapp/Others/AppColorsExtension.dart';
import 'package:workforceclientapp/Others/Constants.dart';
import 'package:workforceclientapp/Others/MyColors.dart';

/// Full-screen loader shown while a job draft is being restored.
///
/// The brand pulse sits in a soft white badge with ripple rings spreading
/// out behind it, above a slim progress bar and three "step" dots that fill
/// in turn. [msg] is shown under the dots only when it is non-empty.
class StepsProgressDialog extends StatefulWidget {
  const StepsProgressDialog({super.key, this.msg});
  final String? msg;

  @override
  State<StepsProgressDialog> createState() => _StepsProgressDialogState();
}

class _StepsProgressDialogState extends State<StepsProgressDialog>
    with SingleTickerProviderStateMixin {
  static const _red = Color(MyColors.themeRedColor);
  Color redLight = Get.context!.appColors.colorRed200;
  static const _dotCount = 3;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final msg = widget.msg?.trim() ?? '';
    return Material(
      color: Get.context!.appColors.whiteColor,
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 180,
                height: 180,
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) => CustomPaint(
                    painter: _RipplePainter(
                      progress: _controller.value,
                      color: _red,
                    ),
                    child: child,
                  ),
                  child: Center(child: _badge()),
                ),
              ),
              const SizedBox(height: 28),
              SizedBox(
                width: 140,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    minHeight: 4,
                    color: _red,
                    backgroundColor: redLight,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) => Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(_dotCount, _dot),
                ),
              ),
              if (msg.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(
                  msg,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Get.context!.appColors.colorNeutral700,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _badge() {
    return Container(
      width: 92,
      height: 92,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: redLight, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: _red.withValues(alpha: 0.18),
            blurRadius: 24,
            spreadRadius: 2,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SvgPicture.asset(
          Constants.isDarkMode.value
              ? "lib/assets/icons/auftragnowIconWhiteRed.svg"
              : "lib/assets/icons/auftragnowRedBalck.svg",
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  /// Each dot lights up in its own third of the cycle, so the row reads
  /// as steps completing one after another.
  Widget _dot(int i) {
    final t = _controller.value * _dotCount;
    final distance = (t - i - 0.5).abs();
    final active = (1 - distance.clamp(0.0, 1.0)).toDouble();
    final width = 8 + 14 * active;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: width,
      height: 8,
      decoration: BoxDecoration(
        color: Color.lerp(redLight, _red, active),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}

/// Two rings growing out from the badge and fading as they spread.
class _RipplePainter extends CustomPainter {
  _RipplePainter({required this.progress, required this.color});

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    const minRadius = 46.0;
    final maxRadius = math.min(size.width, size.height) / 2;

    for (var i = 0; i < 2; i++) {
      final p = (progress + i / 2) % 1.0;
      final eased = Curves.easeOut.transform(p);
      final radius = minRadius + (maxRadius - minRadius) * eased;
      final opacity = (1 - p) * 0.22;
      canvas.drawCircle(
        center,
        radius,
        Paint()..color = color.withValues(alpha: opacity),
      );
    }
  }

  @override
  bool shouldRepaint(_RipplePainter old) =>
      old.progress != progress || old.color != color;
}
