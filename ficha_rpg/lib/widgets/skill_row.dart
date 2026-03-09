import 'package:flutter/material.dart';
import 'sheet_text_field.dart';
import 'sheet_checkbox.dart';

class SkillRow extends StatelessWidget {
  final String name;
  final String skillKey;

  const SkillRow({super.key, required this.name, required this.skillKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            SheetCheckbox(fieldKey: '${skillKey}_trained'),
            Expanded(
              child: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              width: 70,
              child: SheetTextField(
                fieldKey: '${skillKey}_val',
                label: 'Val',
                isNumeric: true,
                textAlign: TextAlign.center,
                enabled: false, // Somente leitura, calcula automático
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 48.0, bottom: 8.0, right: 8.0),
          child: Row(
            children: [
              Expanded(
                child: SheetTextField(
                  fieldKey: '${skillKey}_grad',
                  label: 'Grad',
                  isNumeric: true,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: '${skillKey}_hab',
                  label: 'Hab',
                  isNumeric: true,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: '${skillKey}_sin',
                  label: 'Sin+B',
                  isNumeric: true,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: '${skillKey}_pen',
                  label: 'Pen',
                  isNumeric: true,
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
