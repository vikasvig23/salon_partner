import 'package:flutter/material.dart';
import 'package:flutter/services.dart';


class PinCodeField extends StatefulWidget {
  final int length;
  final void Function(String)? onChanged;
  final TextEditingController? controller;
  final Color? themeColor;
  final Color? borderColor;
  final Color? focusedColor;
  final Color? textColor;

  const PinCodeField({
    Key? key,
    this.length = 6,
    this.onChanged,
    this.controller,
    this.themeColor,
    this.borderColor,
    this.focusedColor,
    this.textColor,
  }) : super(key: key);

  @override
  State<PinCodeField> createState() => _PinCodeFieldState();
}

class _PinCodeFieldState extends State<PinCodeField> {
  late List<FocusNode> _focusNodes;
  late List<TextEditingController> _controllers;

  @override
  void initState() {
    super.initState();

    _focusNodes = List.generate(widget.length, (_) => FocusNode());
    _controllers = List.generate(widget.length, (_) => TextEditingController());

    /// ✅ Sync external controller
    if (widget.controller != null) {
      widget.controller!.addListener(_syncControllers);
    }

    /// ✅ FIX: Prevent keyboard flicker
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_focusNodes.isNotEmpty) {
        _focusNodes[0].requestFocus();
      }
    });
  }

  void _syncControllers() {
    final text = widget.controller!.text.padRight(widget.length);
    for (int i = 0; i < widget.length; i++) {
      _controllers[i].text = i < text.length ? text[i] : '';
    }
  }

  @override
  void dispose() {
    for (final node in _focusNodes) {
      node.dispose();
    }
    for (final ctrl in _controllers) {
      ctrl.dispose();
    }
    widget.controller?.removeListener(_syncControllers);
    super.dispose();
  }

  void _onChanged() {
    String code = _controllers.map((c) => c.text).join();

    widget.onChanged?.call(code);

    if (widget.controller != null) {
      widget.controller!.text = code;
    }
  }

  /// 🔥 Clean TextField builder
  Widget _buildTextField(int i) {
    return TextField(
      controller: _controllers[i],
      focusNode: _focusNodes[i],
      keyboardType: TextInputType.number,
      textAlign: TextAlign.center,
      maxLength: 1,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: widget.textColor ?? Colors.black,
      ),
      decoration: InputDecoration(
        counterText: '',
        filled: true,
        fillColor: widget.themeColor ?? Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: widget.borderColor ?? Colors.black,
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: widget.focusedColor ?? Colors.black,
            width: 2,
          ),
        ),
      ),
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(1),
      ],
      onChanged: (val) {
        if (val.isNotEmpty && i < widget.length - 1) {
          _focusNodes[i + 1].requestFocus();
        } else if (val.isEmpty && i > 0) {
          _focusNodes[i - 1].requestFocus();
        }

        _onChanged();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(widget.length, (i) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: _buildTextField(i),
          ),
        );
      }),
    );
  }
}