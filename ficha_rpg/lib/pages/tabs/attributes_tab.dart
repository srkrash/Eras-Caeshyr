import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../controllers/sheet_controller.dart';
import '../../widgets/sheet_text_field.dart';
import '../../widgets/skill_row.dart';

class AttributesTab extends StatelessWidget {
  const AttributesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(8.0),
      children: [
        _buildBasicInfo(),
        const SizedBox(height: 8),
        _buildTraits(),
        const SizedBox(height: 8),
        _buildMovement(),
        const SizedBox(height: 16),
        _buildAttributeBlock('FORÇA (FOR)', 'for', [
          'Agarrar',
          'Correr/Saltar',
          'Escalar',
          'Nadar',
          'Força Extra 1',
          'Força Extra 2',
        ]),
        _buildAttributeBlock('DESTREZA (DES)', 'des', [
          'Abrir fechaduras',
          'Acrobacias',
          'Arte da Fuga',
          'Cavalgar',
          'Esconder/Furtividade',
          'Fintar',
          'Iniciativa',
          'Prestidigitação',
          'Usar Cordas',
          'Des Extra 1',
        ], extraField: 'REF'),
        _buildAttributeBlock('CONSTITUIÇÃO (CON)', 'con', [
          'Esforço',
          'Fôlego',
          'Recuperação',
          'Suportar Dor',
          'Con Extra 1',
        ], extraField: 'FORT'),
        _buildAttributeBlock('INTELIGÊNCIA (INT)', 'int', [
          'Avaliação',
          'Lecionar',
          'Conhec. Arcano',
          'Conhec. Ciências',
          'Conhec. Culturas',
          'Conhec. Finanças',
          'Conhec. Heráldica',
          'Conhec. História',
          'Conhec. Leis',
          'Conhec. Natureza',
          'Conhec. Planos',
          'Conhec. Religião',
          'Decifrar Códigos',
          'Formular Documentos',
          'Identificar Conjuração',
          'Ofício 1',
          'Ofício 2',
          'Operar Mecanismos',
        ]),
        _buildAttributeBlock('SABEDORIA (SAB)', 'sab', [
          'Cura Médica',
          'Percepção',
          'Pesquisar',
          'Profissão 1',
          'Profissão 2',
          'Sentir Motivação',
          'Sobrevivência',
        ]),
        _buildAttributeBlock('DETERMINAÇÃO (DET)', 'det', [
          'Adestrar Animais',
          'Conjuração',
          'Coragem',
          'Det Extra 1',
        ], extraField: 'VONT'),
        _buildAttributeBlock('SOCIAL (SOC)', 'soc', [
          'Atuação 1',
          'Atuação 2',
          'Blefar',
          'Diplomacia',
          'Disfarces',
          'Obter Informações',
          'Falar Idiomas',
          'Intimidar',
        ]),
      ],
    );
  }

  Widget _buildBasicInfo() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  children: [
                    const SheetTextField(fieldKey: 'jogador', label: 'Jogador'),
                    const SizedBox(height: 8),
                    const SheetTextField(
                      fieldKey: 'campanha',
                      label: 'Campanha',
                    ),
                    const SizedBox(height: 8),
                    const SheetTextField(
                      fieldKey: 'personagem',
                      label: 'Personagem',
                    ),
                    const SizedBox(height: 8),
                    const SheetTextField(
                      fieldKey: 'nivel',
                      label: 'Nível',
                      isNumeric: true,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: const [
                        Expanded(
                          child: SheetTextField(
                            fieldKey: 'idade_gen',
                            label: 'Idade/Gen.',
                          ),
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: SheetTextField(
                            fieldKey: 'tendencia',
                            label: 'Tendência',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const SheetTextField(
                      fieldKey: 'divindades',
                      label: 'Divindades',
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(flex: 2, child: _buildPortraitArea()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPortraitArea() {
    return Consumer<SheetController>(
      builder: (context, controller, child) {
        final String? base64Image = controller.getField(
          'portrait_base64',
          defaultValue: null,
        );

        return InkWell(
          onTap: () => controller.pickPortrait(),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary.withAlpha(127),
              ),
              borderRadius: BorderRadius.circular(4),
              color: Colors.black26,
              image: base64Image != null && base64Image.isNotEmpty
                  ? DecorationImage(
                      image: MemoryImage(base64Decode(base64Image)),
                      fit: BoxFit.cover,
                      alignment: Alignment.topCenter,
                    )
                  : null,
            ),
            child: base64Image == null || base64Image.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person, size: 48, color: Colors.grey),
                        SizedBox(height: 8),
                        Text('Foto', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }

  Widget _buildTraits() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTraitRow('Raça', 'raca'),
            const SizedBox(height: 8),
            _buildTraitRow('Motivação', 'motivacao_1'),
            const SizedBox(height: 8),
            _buildTraitRow('Estereótipo', 'estereotipo'),
            const SizedBox(height: 8),
            _buildTraitRow('Motivação', 'motivacao_2'),
            const SizedBox(height: 8),
            const SheetTextField(
              fieldKey: 'carac_aleatorias',
              label: 'Características Aleatórias',
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTraitRow(String label, String prefix, {bool showNivel = true}) {
    return Row(
      children: [
        Expanded(
          flex: 3,
          child: SheetTextField(fieldKey: prefix, label: label),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: SheetTextField(
            fieldKey: '${prefix}_dv',
            label: 'DV',
            isNumeric: true,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: SheetTextField(
            fieldKey: '${prefix}_ajust',
            label: 'Ajust.',
            isNumeric: true,
          ),
        ),
        if (showNivel) ...[
          const SizedBox(width: 4),
          Expanded(
            child: SheetTextField(
              fieldKey: '${prefix}_nv',
              label: 'Nível',
              isNumeric: true,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildMovement() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Deslocamento',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'desloc_n',
                    label: 'n',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'desloc_x2',
                    label: 'x2',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'desloc_x3',
                    label: 'x3',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'desloc_x4',
                    label: 'x4',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'desloc_x5',
                    label: 'x5',
                    isNumeric: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Carga', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: const [
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'carga_lev',
                    label: 'lev',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'carga_med',
                    label: 'med',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'carga_pes',
                    label: 'pes',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'carga_arr',
                    label: 'arr',
                    isNumeric: true,
                  ),
                ),
                SizedBox(width: 4),
                Expanded(
                  child: SheetTextField(
                    fieldKey: 'carga_erg',
                    label: 'erg',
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

  Widget _buildAttributeBlock(
    String title,
    String keyPrefix,
    List<String> skills, {
    String? extraField,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8.0),
      child: ExpansionTile(
        title: Row(
          children: [
            Expanded(
              flex: 2,
              child: Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SheetTextField(
                fieldKey: '${keyPrefix}_base',
                label: 'Base',
                isNumeric: true,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SheetTextField(
                fieldKey: '${keyPrefix}_mod',
                label: 'Mod',
                isNumeric: true,
                enabled:
                    false, // Opcional: Desabilitar já que ele calcula sozinho
              ),
            ),
          ],
        ),
        children: [
          if (extraField != null)
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 4.0,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SheetTextField(
                      fieldKey: '${keyPrefix}_extra_val',
                      label: extraField,
                      isNumeric: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SheetTextField(
                      fieldKey: '${keyPrefix}_extra_base',
                      label: 'Base',
                      isNumeric: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SheetTextField(
                      fieldKey: '${keyPrefix}_extra_hab',
                      label: 'Hab',
                      isNumeric: true,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SheetTextField(
                      fieldKey: '${keyPrefix}_extra_mod',
                      label: 'Mod',
                      isNumeric: true,
                    ),
                  ),
                ],
              ),
            ),
          const Divider(),
          ...skills.map(
            (s) => SkillRow(
              name: s,
              skillKey:
                  '${keyPrefix}_skill_${s.replaceAll(' ', '_').replaceAll('/', '_').toLowerCase()}',
            ),
          ),
        ],
      ),
    );
  }
}
