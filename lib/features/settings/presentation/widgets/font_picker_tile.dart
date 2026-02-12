import 'package:flutter/material.dart';

class FontPickerTile extends StatelessWidget {
  final String currentFont;
  final double currentSize;
  final ValueChanged<String> onFontChanged;
  final ValueChanged<double> onSizeChanged;

  const FontPickerTile({
    super.key,
    required this.currentFont,
    required this.currentSize,
    required this.onFontChanged,
    required this.onSizeChanged,
  });

  static const _availableFonts = [
    'Roboto',
    'Sans-serif',
    'Serif',
    'Monospace',
    'Cursive',
  ];

  void _showFontPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Escolher Fonte'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: _availableFonts.map((font) {
            final isSelected = font == currentFont;
            return ListTile(
              title: Text(
                font,
                style: TextStyle(
                  fontFamily: font,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                onFontChanged(font);
                Navigator.of(context).pop();
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          title: const Text('Fonte'),
          subtitle: Text(currentFont),
          trailing: const Icon(Icons.font_download),
          onTap: () => _showFontPicker(context),
        ),
        ListTile(
          title: const Text('Tamanho da Fonte'),
          subtitle: Text('${currentSize.toInt()}'),
          trailing: SizedBox(
            width: 180,
            child: Slider(
              value: currentSize,
              min: 10,
              max: 24,
              divisions: 14,
              label: '${currentSize.toInt()}',
              onChanged: onSizeChanged,
            ),
          ),
        ),
      ],
    );
  }
}
