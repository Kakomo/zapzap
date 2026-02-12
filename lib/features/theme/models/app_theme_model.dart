import 'dart:ui';

import 'package:zapzap/common/utils/colors.dart' as c;

class AppThemeModel {
  final Color primaryColor;
  final Color backgroundColor;
  final Color messageColor;
  final Color senderMessageColor;
  final Color appBarColor;
  final Color chatBarColor;
  final String fontFamily;
  final double fontSize;

  const AppThemeModel({
    this.primaryColor = c.tabColor,
    this.backgroundColor = c.backgroundColor,
    this.messageColor = c.messageColor,
    this.senderMessageColor = c.senderMessageColor,
    this.appBarColor = c.appBarColor,
    this.chatBarColor = c.chatBarMessage,
    this.fontFamily = 'Roboto',
    this.fontSize = 14.0,
  });

  AppThemeModel copyWith({
    Color? primaryColor,
    Color? backgroundColor,
    Color? messageColor,
    Color? senderMessageColor,
    Color? appBarColor,
    Color? chatBarColor,
    String? fontFamily,
    double? fontSize,
  }) {
    return AppThemeModel(
      primaryColor: primaryColor ?? this.primaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      messageColor: messageColor ?? this.messageColor,
      senderMessageColor: senderMessageColor ?? this.senderMessageColor,
      appBarColor: appBarColor ?? this.appBarColor,
      chatBarColor: chatBarColor ?? this.chatBarColor,
      fontFamily: fontFamily ?? this.fontFamily,
      fontSize: fontSize ?? this.fontSize,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'primaryColor': primaryColor.toARGB32(),
      'backgroundColor': backgroundColor.toARGB32(),
      'messageColor': messageColor.toARGB32(),
      'senderMessageColor': senderMessageColor.toARGB32(),
      'appBarColor': appBarColor.toARGB32(),
      'chatBarColor': chatBarColor.toARGB32(),
      'fontFamily': fontFamily,
      'fontSize': fontSize,
    };
  }

  factory AppThemeModel.fromMap(Map<String, dynamic> map) {
    return AppThemeModel(
      primaryColor: Color(map['primaryColor'] as int),
      backgroundColor: Color(map['backgroundColor'] as int),
      messageColor: Color(map['messageColor'] as int),
      senderMessageColor: Color(map['senderMessageColor'] as int),
      appBarColor: Color(map['appBarColor'] as int),
      chatBarColor: Color(map['chatBarColor'] as int),
      fontFamily: map['fontFamily'] as String,
      fontSize: (map['fontSize'] as num).toDouble(),
    );
  }

  // Pre-sets de temas
  static const whatsappOriginal = AppThemeModel();

  static const dark = AppThemeModel(
    primaryColor: Color(0xFF00BFA5),
    backgroundColor: Color(0xFF0D1117),
    messageColor: Color(0xFF1F6E8C),
    senderMessageColor: Color(0xFF1A1A2E),
    appBarColor: Color(0xFF161B22),
    chatBarColor: Color(0xFF161B22),
  );

  static const light = AppThemeModel(
    primaryColor: Color(0xFF075E54),
    backgroundColor: Color(0xFFECE5DD),
    messageColor: Color(0xFFDCF8C6),
    senderMessageColor: Color(0xFFFFFFFF),
    appBarColor: Color(0xFF075E54),
    chatBarColor: Color(0xFFF0F0F0),
  );
}
