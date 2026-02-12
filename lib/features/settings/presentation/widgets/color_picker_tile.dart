import 'package:flutter/material.dart';

class ColorPickerTile extends StatelessWidget {
  final String label;
  final Color currentColor;
  final ValueChanged<Color> onColorChanged;

  const ColorPickerTile({
    super.key,
    required this.label,
    required this.currentColor,
    required this.onColorChanged,
  });

  void _showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => _ColorPickerDialog(
        label: label,
        initialColor: currentColor,
        onColorChanged: onColorChanged,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(label),
      trailing: GestureDetector(
        onTap: () => _showColorPicker(context),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: currentColor,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey),
          ),
        ),
      ),
      onTap: () => _showColorPicker(context),
    );
  }
}

class _ColorPickerDialog extends StatefulWidget {
  final String label;
  final Color initialColor;
  final ValueChanged<Color> onColorChanged;

  const _ColorPickerDialog({
    required this.label,
    required this.initialColor,
    required this.onColorChanged,
  });

  @override
  State<_ColorPickerDialog> createState() => _ColorPickerDialogState();
}

class _ColorPickerDialogState extends State<_ColorPickerDialog> {
  late HSVColor _hsv;
  late TextEditingController _hexController;

  static const _presetColors = [
    Color(0xFF00A884),
    Color(0xFF075E54),
    Color(0xFF128C7E),
    Color(0xFF25D366),
    Color(0xFF0D1117),
    Color(0xFF1A1A2E),
    Color(0xFF1F6E8C),
    Color(0xFF00BFA5),
    Color(0xFFE91E63),
    Color(0xFF9C27B0),
    Color(0xFF3F51B5),
    Color(0xFF2196F3),
    Color(0xFFFF9800),
    Color(0xFF795548),
    Color(0xFFECE5DD),
    Color(0xFFDCF8C6),
    Color(0xFF0B141A),
    Color(0xFF005C4B),
    Color(0xFFFFFFFF),
    Color(0xFF000000),
  ];

  @override
  void initState() {
    super.initState();
    _hsv = HSVColor.fromColor(widget.initialColor);
    _hexController = TextEditingController(text: _colorToHex(_hsv.toColor()));
  }

  @override
  void dispose() {
    _hexController.dispose();
    super.dispose();
  }

  String _colorToHex(Color c) {
    return c.toARGB32().toRadixString(16).substring(2).toUpperCase();
  }

  void _updateFromHSV(HSVColor hsv) {
    setState(() {
      _hsv = hsv;
      _hexController.text = _colorToHex(hsv.toColor());
    });
  }

  void _updateFromHex(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) {
      final value = int.tryParse('FF$hex', radix: 16);
      if (value != null) {
        setState(() {
          _hsv = HSVColor.fromColor(Color(value));
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _hsv.toColor();

    return AlertDialog(
      title: Text(widget.label),
      contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      content: SizedBox(
        width: 300,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // SV Palette
              SizedBox(
                height: 200,
                child: _SVPalette(
                  hue: _hsv.hue,
                  saturation: _hsv.saturation,
                  value: _hsv.value,
                  onChanged: (s, v) {
                    _updateFromHSV(_hsv.withSaturation(s).withValue(v));
                  },
                ),
              ),
              const SizedBox(height: 12),
              // Hue bar
              SizedBox(
                height: 28,
                child: _HueBar(
                  hue: _hsv.hue,
                  onChanged: (h) => _updateFromHSV(_hsv.withHue(h)),
                ),
              ),
              const SizedBox(height: 16),
              // Color preview + hex input
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: _hexController,
                      decoration: const InputDecoration(
                        prefixText: '#',
                        labelText: 'Hex',
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      onSubmitted: _updateFromHex,
                      onChanged: _updateFromHex,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // Presets
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _presetColors.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 6),
                  itemBuilder: (context, index) {
                    final preset = _presetColors[index];
                    final isSelected =
                        preset.toARGB32() == color.toARGB32();
                    return GestureDetector(
                      onTap: () =>
                          _updateFromHSV(HSVColor.fromColor(preset)),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: preset,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected ? Colors.white : Colors.grey,
                            width: isSelected ? 2.5 : 1,
                          ),
                        ),
                        child: isSelected
                            ? Icon(Icons.check,
                                color: preset.computeLuminance() > 0.5
                                    ? Colors.black
                                    : Colors.white,
                                size: 18)
                            : null,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () {
            widget.onColorChanged(color);
            Navigator.pop(context);
          },
          child: const Text('Confirmar'),
        ),
      ],
    );
  }
}

// ───── Saturation/Value palette ─────
class _SVPalette extends StatelessWidget {
  final double hue;
  final double saturation;
  final double value;
  final void Function(double saturation, double value) onChanged;

  const _SVPalette({
    required this.hue,
    required this.saturation,
    required this.value,
    required this.onChanged,
  });

  void _handleInteraction(Offset localPosition, Size size) {
    final s = (localPosition.dx / size.width).clamp(0.0, 1.0);
    final v = 1.0 - (localPosition.dy / size.height).clamp(0.0, 1.0);
    onChanged(s, v);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final size = Size(constraints.maxWidth, constraints.maxHeight);
      return GestureDetector(
        onPanStart: (d) => _handleInteraction(d.localPosition, size),
        onPanUpdate: (d) => _handleInteraction(d.localPosition, size),
        onTapDown: (d) => _handleInteraction(d.localPosition, size),
        child: CustomPaint(
          size: size,
          painter: _SVPainter(hue: hue),
          child: Stack(
            children: [
              Positioned(
                left: saturation * size.width - 10,
                top: (1.0 - value) * size.height - 10,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2.5),
                    boxShadow: const [
                      BoxShadow(color: Colors.black38, blurRadius: 3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _SVPainter extends CustomPainter {
  final double hue;
  _SVPainter({required this.hue});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    // Base hue color
    final hueColor = HSVColor.fromAHSV(1, hue, 1, 1).toColor();

    // White to hue gradient (saturation)
    final satGradient = LinearGradient(
      colors: [Colors.white, hueColor],
    );
    canvas.drawRect(rect, Paint()..shader = satGradient.createShader(rect));

    // Transparent to black gradient (value)
    final valGradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Colors.transparent, Colors.black],
    );
    canvas.drawRect(rect, Paint()..shader = valGradient.createShader(rect));
  }

  @override
  bool shouldRepaint(_SVPainter old) => old.hue != hue;
}

// ───── Hue bar ─────
class _HueBar extends StatelessWidget {
  final double hue;
  final ValueChanged<double> onChanged;

  const _HueBar({required this.hue, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final width = constraints.maxWidth;
      return GestureDetector(
        onPanStart: (d) =>
            onChanged((d.localPosition.dx / width * 360).clamp(0, 360)),
        onPanUpdate: (d) =>
            onChanged((d.localPosition.dx / width * 360).clamp(0, 360)),
        onTapDown: (d) =>
            onChanged((d.localPosition.dx / width * 360).clamp(0, 360)),
        child: CustomPaint(
          size: Size(width, constraints.maxHeight),
          painter: _HuePainter(),
          child: Stack(
            children: [
              Positioned(
                left: (hue / 360) * width - 8,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 16,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.white, width: 2.5),
                    boxShadow: const [
                      BoxShadow(color: Colors.black38, blurRadius: 3),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _HuePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final colors = List.generate(
      7,
      (i) => HSVColor.fromAHSV(1, i * 60.0, 1, 1).toColor(),
    );
    final gradient = LinearGradient(colors: colors);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(6));
    canvas.drawRRect(rrect, Paint()..shader = gradient.createShader(rect));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
