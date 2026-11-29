import 'package:material_ui/material_ui.dart';

enum ActionButtonVariant { filled, outlined, text }

enum ActionButtonSize { large, small }

enum ActionButtonColor { teal, danger }

class ActionButton extends StatelessWidget {
  final String label;
  final ActionButtonVariant variant;
  final ActionButtonSize size;
  final ActionButtonColor color;

  final VoidCallback? onPressed;

  final bool loading;
  final bool disabled;

  const ActionButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = ActionButtonVariant.filled,
    this.size = ActionButtonSize.large,
    this.color = ActionButtonColor.teal,
    this.loading = false,
    this.disabled = false,
  });

  static const teal = Color(0xFF0B7A72);
  static const red = Color(0xFFC6362B);

  static const textDark = Color(0xFF101917);
  static const textMuted = Color(0xFF647573);

  static const border = Color(0xFFDDE5E4);
  static const disabledBg = Color(0xFFEAF0F0);
  static const disabledBorder = Color(0xFFC7D3D2);

  bool get _disabled => disabled || onPressed == null || loading;

  Color get _accent => color == ActionButtonColor.danger ? red : teal;

  double get _height => size == ActionButtonSize.large ? 44 : 40;

  double get _fontSize => size == ActionButtonSize.large ? 17 : 15;

  double get _horizontalPadding => size == ActionButtonSize.large ? 26 : 20;

  ButtonStyle get _buttonStyle {
    return ButtonStyle(
      minimumSize: WidgetStatePropertyAll(Size(0, _height)),
      padding: WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: _horizontalPadding),
      ),
      textStyle: WidgetStatePropertyAll(
        TextStyle(fontSize: _fontSize, fontWeight: FontWeight.w600),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      animationDuration: const Duration(milliseconds: 150),
      enableFeedback: true,

      backgroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return variant == ActionButtonVariant.filled
              ? disabledBg
              : Colors.transparent;
        }

        switch (variant) {
          case ActionButtonVariant.filled:
            return _accent;
          case ActionButtonVariant.outlined:
          case ActionButtonVariant.text:
            return Colors.transparent;
        }
      }),

      foregroundColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return textMuted;
        }

        return variant == ActionButtonVariant.filled
            ? Colors.white
            : variant == ActionButtonVariant.outlined
            ? textDark
            : _accent;
      }),

      overlayColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.pressed)) {
          return variant == ActionButtonVariant.filled
              ? Colors.white.withValues(alpha: 0.16)
              : _accent.withValues(alpha: 0.12);
        }

        if (states.contains(WidgetState.hovered)) {
          return variant == ActionButtonVariant.filled
              ? Colors.white.withValues(alpha: 0.08)
              : _accent.withValues(alpha: 0.08);
        }

        if (states.contains(WidgetState.focused)) {
          return _accent.withValues(alpha: 0.12);
        }

        return null;
      }),

      side: WidgetStateProperty.resolveWith((states) {
        if (variant != ActionButtonVariant.outlined) {
          return BorderSide.none;
        }

        if (states.contains(WidgetState.disabled)) {
          return const BorderSide(color: disabledBorder, width: 1.2);
        }

        return const BorderSide(color: border, width: 1.2);
      }),

      elevation: const WidgetStatePropertyAll(0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final VoidCallback? callback = _disabled ? null : onPressed;

    final child = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (loading) ...[
          SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(
              strokeWidth: 2.25,
              color: _disabled ? textMuted : Colors.white,
            ),
          ),
          const SizedBox(width: 10),
        ],
        Text(label),
      ],
    );

    switch (variant) {
      case ActionButtonVariant.filled:
        return ElevatedButton(
          onPressed: callback,
          style: _buttonStyle,
          child: child,
        );

      case ActionButtonVariant.outlined:
        return OutlinedButton(
          onPressed: callback,
          style: _buttonStyle,
          child: child,
        );

      case ActionButtonVariant.text:
        return TextButton(
          onPressed: callback,
          style: _buttonStyle,
          child: child,
        );
    }
  }
}
