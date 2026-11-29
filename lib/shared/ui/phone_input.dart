import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class PhoneInput extends StatefulWidget {
  final String label;
  final bool error;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;

  const PhoneInput({
    super.key,
    required this.label,
    required this.error,
    required this.onChanged,
    this.controller,
  });

  @override
  State<PhoneInput> createState() => _PhoneInputState();
}

class _PhoneInputState extends State<PhoneInput> {
  late final TextEditingController _controller;

  late final MaskTextInputFormatter _maskFormatter;

  @override
  void initState() {
    super.initState();

    _controller = widget.controller ?? TextEditingController();

    _maskFormatter = MaskTextInputFormatter(
      mask: '(###) ###-##-##',
      filter: {"#": RegExp(r'[0-9]')},
      initialText: _controller.text,
    );

    if (_controller.text.isNotEmpty) {
      _controller.value =
          _maskFormatter.updateMask(mask: '(###) ###-##-##').text.isEmpty
          ? TextEditingValue.empty
          : TextEditingValue(
              text: _maskFormatter.getMaskedText(),
              selection: TextSelection.collapsed(
                offset: _maskFormatter.getMaskedText().length,
              ),
            );
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onChanged(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');

    widget.onChanged(digits.isEmpty ? '' : '+7$digits');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(fontSize: 13, color: Color(0xFF4A5957)),
        ),

        const SizedBox(height: 6),

        TextField(
          controller: _controller,
          keyboardType: TextInputType.phone,
          textInputAction: TextInputAction.done,

          style: const TextStyle(fontSize: 15, color: Color(0xFF101917)),
          cursorColor: const Color(0xFF0B7A72),
          cursorErrorColor: const Color(0xFFC6362B),

          inputFormatters: [_maskFormatter],
          onChanged: _onChanged,

          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 8,
            ),

            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 16, right: 4),
              child: Text(
                '+7',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF596568),
                ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 0,
              minHeight: 0,
            ),

            hintText: '(___) ___-__-__',
            hintStyle: const TextStyle(fontSize: 15, color: Color(0xFF5E6F6D)),

            filled: true,
            fillColor: Colors.white,

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFDDE5E4)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFDDE5E4)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF0B7A72), width: 2),
            ),

            error: widget.error ? const SizedBox() : null,
            errorStyle: const TextStyle(fontSize: 0, height: 0),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFC6362B)),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFC6362B), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
