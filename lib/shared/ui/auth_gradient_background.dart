import 'package:komandor_start/shared/ui/custom_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Soft brand ellipse at the bottom — reused on all auth screens.
class AuthGradientBackground extends StatelessWidget {
  const AuthGradientBackground({super.key, this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final brandSoft = Theme.of(context).extension<CustomColors>()?.brandSoft ??
        AppColors.brandSoft;

    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.white),
        Align(
          alignment: Alignment.bottomCenter,
          child: IgnorePointer(
            child: SizedBox(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.42,
              child: CustomPaint(
                painter: _AuthEllipsePainter(color: brandSoft),
              ),
            ),
          ),
        ),
        if (child != null) child!,
      ],
    );
  }
}

class _AuthEllipsePainter extends CustomPainter {
  const _AuthEllipsePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, 0.55),
        radius: 0.95,
        colors: [
          color,
          color.withValues(alpha: 0),
        ],
        stops: const [0.0, 1.0],
      ).createShader(Offset.zero & size);

    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height * 0.85),
      width: size.width * 1.6,
      height: size.height * 1.15,
    );
    canvas.drawOval(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _AuthEllipsePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
