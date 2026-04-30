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
    super.key,
    this.length = 4,
    this.onChanged,
    this.controller,
    this.themeColor,
    this.borderColor,
    this.focusedColor,
    this.textColor,
  });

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
    _controllers = List.generate(widget.length, (i) => TextEditingController());
    if (widget.controller != null) {
      widget.controller!.addListener(_syncControllers);
    }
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
    if (widget.controller != null) {
      widget.controller!.removeListener(_syncControllers);
    }
    super.dispose();
  }

  void _onChanged() {
    String code = _controllers.map((c) => c.text).join();
    widget.onChanged?.call(code);
    if (widget.controller != null) {
      widget.controller!.text = code;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.length, (i) {
        return Container(
          width: 50,
          margin: const EdgeInsets.symmetric(horizontal: 8),
          child: TextField(
            controller: _controllers[i],
            focusNode: _focusNodes[i],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: widget.textColor ?? Colors.black,
            ),
            decoration: InputDecoration(
              counterText: '',
              filled: true,
              fillColor: widget.themeColor ?? Colors.white,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: widget.borderColor ?? Colors.grey, width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: widget.focusedColor ?? Colors.blue, width: 2),
              ),
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(1),
            ],
            onChanged: (val) {
              if (val.isNotEmpty && i < widget.length - 1) {
                FocusScope.of(context).requestFocus(_focusNodes[i + 1]);
              }
              if (val.isEmpty && i > 0) {
                FocusScope.of(context).requestFocus(_focusNodes[i - 1]);
              }
              _onChanged();
            },
          ),
        );
      }),
    );
  }
}
