import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zapzap/features/theme/controller/theme_controller.dart';
import 'package:zapzap/features/theme/models/app_theme_model.dart';
import 'package:zapzap/features/theme/widgets/color_picker_tile.dart';
import 'package:zapzap/features/theme/widgets/font_picker_tile.dart';

class DesignSettingsScreen extends ConsumerWidget {
  static const routeName = '/design-settings';

  const DesignSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeControllerProvider);
    final controller = ref.read(themeControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Design'),
      ),
      body: ListView(
        children: [
          // Pre-sets
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Temas Prontos',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          _PresetTile(
            label: 'WhatsApp Original',
            icon: Icons.chat_bubble,
            color: const Color(0xFF00A884),
            onTap: () => controller.applyPreset(AppThemeModel.whatsappOriginal),
          ),
          _PresetTile(
            label: 'Dark',
            icon: Icons.dark_mode,
            color: const Color(0xFF00BFA5),
            onTap: () => controller.applyPreset(AppThemeModel.dark),
          ),
          _PresetTile(
            label: 'Light',
            icon: Icons.light_mode,
            color: const Color(0xFF075E54),
            onTap: () => controller.applyPreset(AppThemeModel.light),
          ),
          const Divider(),

          // Cores
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Cores',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          ColorPickerTile(
            label: 'Cor Primaria',
            currentColor: theme.primaryColor,
            onColorChanged: controller.setPrimaryColor,
          ),
          ColorPickerTile(
            label: 'Cor de Fundo',
            currentColor: theme.backgroundColor,
            onColorChanged: controller.setBackgroundColor,
          ),
          ColorPickerTile(
            label: 'Cor da AppBar',
            currentColor: theme.appBarColor,
            onColorChanged: controller.setAppBarColor,
          ),
          ColorPickerTile(
            label: 'Cor da Mensagem Enviada',
            currentColor: theme.messageColor,
            onColorChanged: controller.setMessageColor,
          ),
          ColorPickerTile(
            label: 'Cor da Mensagem Recebida',
            currentColor: theme.senderMessageColor,
            onColorChanged: controller.setSenderMessageColor,
          ),
          ColorPickerTile(
            label: 'Cor da Barra de Chat',
            currentColor: theme.chatBarColor,
            onColorChanged: controller.setChatBarColor,
          ),
          const Divider(),

          // Fonte
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Text(
              'Tipografia',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          FontPickerTile(
            currentFont: theme.fontFamily,
            currentSize: theme.fontSize,
            onFontChanged: controller.setFontFamily,
            onSizeChanged: controller.setFontSize,
          ),
          const Divider(),

          // Reset
          Padding(
            padding: const EdgeInsets.all(16),
            child: OutlinedButton.icon(
              onPressed: controller.resetToDefault,
              icon: const Icon(Icons.restore),
              label: const Text('Restaurar Padrao'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ),

          // Preview
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(
              'Preview',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          _ChatPreview(theme: theme),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _PresetTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _PresetTile({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color,
        child: Icon(icon, color: Colors.white, size: 20),
      ),
      title: Text(label),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}

class _ChatPreview extends StatelessWidget {
  final AppThemeModel theme;

  const _ChatPreview({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade700),
      ),
      child: Column(
        children: [
          // AppBar preview
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: theme.appBarColor,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(12)),
            ),
            child: Row(
              children: [
                const CircleAvatar(radius: 16, child: Icon(Icons.person, size: 18)),
                const SizedBox(width: 12),
                Text(
                  'Contato',
                  style: TextStyle(
                    fontFamily: theme.fontFamily,
                    fontSize: theme.fontSize,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          // Messages preview
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _BubblePreview(
                  text: 'Oi! Tudo bem?',
                  color: theme.senderMessageColor,
                  fontFamily: theme.fontFamily,
                  fontSize: theme.fontSize,
                  alignment: CrossAxisAlignment.start,
                ),
                const SizedBox(height: 8),
                _BubblePreview(
                  text: 'Tudo otimo! E voce?',
                  color: theme.messageColor,
                  fontFamily: theme.fontFamily,
                  fontSize: theme.fontSize,
                  alignment: CrossAxisAlignment.end,
                ),
              ],
            ),
          ),
          // Chat bar preview
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: theme.chatBarColor,
              borderRadius:
                  const BorderRadius.vertical(bottom: Radius.circular(12)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.backgroundColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Mensagem',
                      style: TextStyle(
                        fontFamily: theme.fontFamily,
                        fontSize: theme.fontSize,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: theme.primaryColor,
                  child: const Icon(Icons.send, color: Colors.white, size: 18),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BubblePreview extends StatelessWidget {
  final String text;
  final Color color;
  final String fontFamily;
  final double fontSize;
  final CrossAxisAlignment alignment;

  const _BubblePreview({
    required this.text,
    required this.color,
    required this.fontFamily,
    required this.fontSize,
    required this.alignment,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: fontSize,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
