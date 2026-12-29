import 'package:crypto_currency/config/services/biometric_preference_service.dart';
import 'package:crypto_currency/config/services/biometric_service.dart';
import 'package:crypto_currency/feature/wallet/presentation/screens/wallet_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static const String wallet = '/';

  static final Map<String, WidgetBuilder> routes = {
    wallet: (context) => WalletPage(
      biometricService: context.read<BiometricService>(),
      biometricPreferenceService: context.read<BiometricPreferenceService>(),
    ),
  };
}
