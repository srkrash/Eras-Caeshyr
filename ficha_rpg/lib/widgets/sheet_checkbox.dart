import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/sheet_controller.dart';

class SheetCheckbox extends StatelessWidget {
  final String fieldKey;
  final String label;

  const SheetCheckbox({super.key, required this.fieldKey, this.label = ''});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<SheetController>();
    final bool value =
        controller.getField(fieldKey, defaultValue: false) == true;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          visualDensity: VisualDensity.compact,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          onChanged: (val) {
            controller.updateField(fieldKey, val);
          },
        ),
        if (label.isNotEmpty) Text(label),
      ],
    );
  }
}
