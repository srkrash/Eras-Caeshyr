import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/sheet_controller.dart';

class SheetTextField extends StatefulWidget {
  final String fieldKey;
  final String label;
  final int? maxLines;
  final bool isNumeric;
  final TextAlign textAlign;
  final bool enabled;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlignVertical? textAlignVertical;
  final bool expands;
  final String? defaultValue;

  const SheetTextField({
    super.key,
    required this.fieldKey,
    required this.label,
    this.maxLines = 1,
    this.isNumeric = false,
    this.textAlign = TextAlign.start,
    this.enabled = true,
    this.fontSize,
    this.fontWeight,
    this.textAlignVertical,
    this.expands = false,
    this.defaultValue,
  });

  @override
  State<SheetTextField> createState() => _SheetTextFieldState();
}

class _SheetTextFieldState extends State<SheetTextField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final sheetController = context.read<SheetController>();
    var textValue = sheetController.getField(widget.fieldKey).toString();
    if (textValue.isEmpty && widget.defaultValue != null) {
      textValue = widget.defaultValue!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<SheetController>().updateField(widget.fieldKey, textValue);
      });
    }
    _controller = TextEditingController(text: textValue);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final sheetController = context.watch<SheetController>();
    var currentValue = sheetController.getField(widget.fieldKey).toString();
    if (currentValue.isEmpty && widget.defaultValue != null) {
      currentValue = widget.defaultValue!;
    }
    if (_controller.text != currentValue) {
      _controller.value = _controller.value.copyWith(
        text: currentValue,
        selection: TextSelection.collapsed(offset: currentValue.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLines: widget.expands ? null : widget.maxLines,
      expands: widget.expands,
      textAlign: widget.textAlign,
      textAlignVertical: widget.textAlignVertical,
      keyboardType: widget.isNumeric
          ? TextInputType.number
          : TextInputType.text,
      enabled: widget.enabled,
      style: TextStyle(
        color: Theme.of(context).colorScheme.primary,
        fontSize: widget.fontSize,
        fontWeight: widget.fontWeight,
      ),
      decoration: InputDecoration(
        labelText: widget.label,
        border: const OutlineInputBorder(),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      ),
      onChanged: (value) {
        context.read<SheetController>().updateField(widget.fieldKey, value);
      },
    );
  }
}
