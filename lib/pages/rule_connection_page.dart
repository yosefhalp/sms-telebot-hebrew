import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants.dart';
import '../l10n/generated/app_localizations.dart';
import '../state.dart';
import 'connections/registry.dart';

class RuleConnectionPage extends StatelessWidget {
  const RuleConnectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.select<AppState, String?>(
      (state) => state.selectedRule?['provider'] as String?,
    ) ?? ProviderId.telegram;

    final builder = connectionProviders[provider];
    if (builder == null) {
      return Center(child: Text(AppLocalizations.of(context)!.error_unknownProvider(provider)));
    }

    return builder();
  }
}
