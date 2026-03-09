import 'package:flutter/material.dart';
import '../../widgets/sheet_text_field.dart';

class CombatTab extends StatelessWidget {
  const CombatTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildHealthBlock('PV', 'pv', [
          'DV',
          'mod CON',
          'rec/dia',
          'temp rec.',
        ]),
        const SizedBox(height: 8),
        _buildHealthBlock('VIT', 'vit', [
          'DV',
          'bônus hab.',
          'rec/dia',
          'temp rec.',
        ]),
        const SizedBox(height: 16),
        _buildDefenseTotal(),
        const SizedBox(height: 8),
        _buildProtectionsList(),
        const SizedBox(height: 16),
        _buildWeaponBlock('1', 'arma1'),
        _buildWeaponBlock('2', 'arma2'),
        _buildWeaponBlock('3', 'arma3'),
      ],
    );
  }

  Widget _buildHealthBlock(String title, String prefix, List<String> fields) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_f1',
                    label: fields[0],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_f2',
                    label: fields[1],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_f3',
                    label: fields[2],
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_f4',
                    label: fields[3],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (title == 'PV')
              const SheetTextField(
                fieldKey: 'rd_total',
                label: 'RD total',
                isNumeric: true,
              )
            else if (title == 'VIT')
              Row(
                children: const [
                  Expanded(
                    child: SheetTextField(
                      fieldKey: 'vit_nat',
                      label: 'nat',
                      isNumeric: true,
                    ),
                  ),
                  SizedBox(width: 4),
                  Expanded(
                    child: SheetTextField(
                      fieldKey: 'vit_prot',
                      label: 'prot',
                      isNumeric: true,
                    ),
                  ),
                  SizedBox(width: 4),
                  Expanded(
                    child: SheetTextField(
                      fieldKey: 'vit_outro',
                      label: 'outro',
                      isNumeric: true,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefenseTotal() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'DEF TOTAL',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Esquerda (Quadrado grandão para o Total)
                const SizedBox(
                  width: 90,
                  height:
                      98, // Força a altura para bater com as 2 linhas da direita
                  child: SheetTextField(
                    fieldKey: 'def_total',
                    label: 'TOTAL',
                    expands: true,
                    textAlign: TextAlign.center,
                    textAlignVertical: TextAlignVertical.center,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    enabled: false,
                  ),
                ),
                const SizedBox(width: 8),
                // Direita (Duas linhas de 4)
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        children: const [
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_nat',
                              label: 'Valor Natural',
                              isNumeric: true,
                              enabled: false,
                              defaultValue: '11',
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_bmd',
                              label: '↓BMD',
                              isNumeric: true,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_prot',
                              label: 'DEF prot',
                              isNumeric: true,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_hab1',
                              label: 'HAB',
                              isNumeric: true,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: const [
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_hab2',
                              label: 'HAB',
                              isNumeric: true,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_hab3',
                              label: 'HAB',
                              isNumeric: true,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_mag',
                              label: 'MAG',
                              isNumeric: true,
                            ),
                          ),
                          SizedBox(width: 4),
                          Expanded(
                            child: SheetTextField(
                              fieldKey: 'def_t_mod',
                              label: 'MOD',
                              isNumeric: true,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProtectionsList() {
    return Card(
      child: ExpansionTile(
        title: const Text(
          'PROTEÇÕES',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        children: [
          _buildProtectionRow('1'),
          _buildProtectionRow('2'),
          _buildProtectionRow('3'),
          _buildProtectionRow('4'),
          _buildProtectionRow('M'),
        ],
      ),
    );
  }

  Widget _buildProtectionRow(String index) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white24)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                ' $index ',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 3,
                child: SheetTextField(
                  fieldKey: 'prot_${index}_nome',
                  label: 'PROTEÇÃO',
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_def',
                  label: 'DEF',
                  isNumeric: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_bmd',
                  label: 'BMD',
                  isNumeric: true,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_fca',
                  label: 'FCA/%',
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_desloc',
                  label: 'DESLOC',
                  isNumeric: true,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_pen',
                  label: 'PEN',
                  isNumeric: true,
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: SheetTextField(
                  fieldKey: 'prot_${index}_rd',
                  label: 'RD',
                  isNumeric: true,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeaponBlock(String index, String prefix) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  ' Armamento $index ',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: 80,
                  child: SheetTextField(
                    fieldKey: '${prefix}_ba',
                    label: 'BA',
                    isNumeric: true,
                  ),
                ),
                const SizedBox(width: 8),
                SizedBox(
                  width: 80,
                  child: SheetTextField(
                    fieldKey: '${prefix}_mod',
                    label: 'mod.',
                    isNumeric: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_atq_total',
                    label: 'Atq. Total',
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  flex: 2,
                  child: SheetTextField(
                    fieldKey: '${prefix}_calc',
                    label: '(BA) + (mod) + (bônus) + (mag)',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: SheetTextField(
                    fieldKey: '${prefix}_nome',
                    label: 'ARMAMENTO',
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_dano',
                    label: 'DANO',
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_dec',
                    label: 'dec.',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: SheetTextField(fieldKey: '${prefix}_id', label: 'ID'),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_hab',
                    label: 'Hab',
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: '${prefix}_wmod',
                    label: 'Mod',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            SheetTextField(
              fieldKey: '${prefix}_obs',
              label: 'Obs e + modos de ataque',
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
