import 'package:flutter/material.dart';
import 'package:zapzap/core/widgets/error.dart';
import 'package:zapzap/features/auth/presentation/screens/login_screen.dart';
import 'package:zapzap/features/auth/presentation/screens/otp_screen.dart';
import 'package:zapzap/features/auth/presentation/screens/user_information_screen.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_chat_screen.dart';
import 'package:zapzap/features/groups/presentation/screens/create_group_screen.dart';
import 'package:zapzap/features/status/presentation/screens/status_screen.dart';
import 'package:zapzap/features/status/domain/entities/status_entity.dart';
import 'package:zapzap/features/contacts/presentation/screens/select_contacts_screen.dart';
import 'package:zapzap/features/settings/presentation/screens/design_settings_screen.dart';
import 'package:zapzap/features/chat/presentation/screens/mobile_layout_screen.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case LoginScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const LoginScreen(),
      );
    case OTPScreen.routeName:
      final verificationId = settings.arguments as String;
      return MaterialPageRoute(
        builder: (context) => OTPScreen(verificationId: verificationId),
      );
    case UserInformationScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const UserInformationScreen(),
      );
    case StatusScreen.routeName:
      final status = settings.arguments as StatusEntity;
      return MaterialPageRoute(
        builder: (context) => StatusScreen(status: status),
      );
    case CreateGroupScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const CreateGroupScreen(),
      );
    case SelectContactsScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const SelectContactsScreen(),
      );
    case MobileChatScreen.routeName:
      final arguments = settings.arguments as Map<String, dynamic>;
      final name = arguments['name'] as String;
      final uid = arguments['uid'] as String;
      return MaterialPageRoute(
        builder: (context) => MobileChatScreen(name: name, uid: uid),
      );
    case MobileLayoutScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const MobileLayoutScreen(),
      );
    case DesignSettingsScreen.routeName:
      return MaterialPageRoute(
        builder: (context) => const DesignSettingsScreen(),
      );
    default:
      return MaterialPageRoute(
        builder: (context) => const Scaffold(
          body: ErrorScreen(error: 'Essa pagina nao existe.'),
        ),
      );
  }
}
