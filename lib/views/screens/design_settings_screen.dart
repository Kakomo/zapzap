import 'package:flutter/material.dart';
import 'package:zapzap/contracts/design_settings_contract.dart';
import 'package:zapzap/presenters/design_settings_presenter.dart';
import 'package:zapzap/core/theme/app_theme_model.dart';
import 'package:zapzap/views/widgets/color_picker_tile.dart';
import 'package:zapzap/views/widgets/font_picker_tile.dart';

class DesignSettingsScreen extends StatefulWidget {
  static const routeName = '/design-settings';

  const DesignSettingsScreen({super.key});

  @override
  State<DesignSettingsScreen> createState() => _DesignSettingsScreenState();
}

class _DesignSettingsScreenState extends State<DesignSettingsScreen>
    implements DesignSettingsViewContract {
  late final DesignSettingsPresenter _presenter;
  AppThemeModel _theme = const AppThemeModel();

  @override
  void initState() {
    super.initState();
    _presenter = DesignSettingsPresenter(this);
    _presenter.loadTheme();
  }

  @override
  void dispose() {
    _presenter.dispose();
    super.dispose();
  }

  @override
  void showTheme(AppThemeModel theme) {
    setState(() => _theme = theme);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Design'),
      ),
      body: ListView(
        children: [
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
            onTap: () => _presenter.applyPreset(AppThemeModel.whatsappOriginal),
          ),
          _PresetTile(
            label: 'Dark',
            icon: Icons.dark_mode,
            color: const Color(0xFF00BFA5),
            onTap: () => _presenter.applyPreset(AppThemeModel.dark),
          ),
          _PresetTile(
            label: 'Light',
            icon: Icons.light_mode,
            color: const Color(0xFF075E54),
            onTap: () => _presenter.applyPreset(AppThemeModel.light),
          ),
          const Divider(),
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
            currentColor: _theme.primaryColor,
            onColorChanged: _presenter.setPrimaryColor,
          ),
          ColorPickerTile(
            label: 'Cor de Fundo',
            currentColor: _theme.backgroundColor,
            onColorChanged: _presenter.setBackgroundColor,
          ),
          ColorPickerTile(
            label: 'Cor da AppBar',
            currentColor: _theme.appBarColor,
            onColorChanged: _presenter.setAppBarColor,
          ),
          ColorPickerTile(
            label: 'Cor da Mensagem Enviada',
            currentColor: _theme.messageColor,
            onColorChanged: _presenter.setMessageColor,
          ),
          ColorPickerTile(
            label: 'Cor da Mensagem Recebida',
            currentColor: _theme.senderMessageColor,
            onColorChanged: _presenter.setSenderMessageColor,
          ),
          ColorPickerTile(
            label: 'Cor da Barra de Chat',
            currentColor: _theme.chatBarColor,
            onColorChanged: _presenter.setChatBarColor,
          ),
          const Divider(),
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
            currentFont: _theme.fontFamily,
            currentSize: _theme.fontSize,
            onFontChanged: _presenter.setFontFamily,
            onSizeChanged: _presenter.setFontSize,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: OutlinedButton.icon(
              onPressed: _presenter.resetToDefault,
              icon: const Icon(Icons.restore),
              label: const Text('Restaurar Padrao'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.red,
                side: const BorderSide(color: Colors.red),
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
          ),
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
          _ChatPreview(theme: _theme),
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
