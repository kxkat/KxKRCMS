import "package:kxkrcms/l10n/app_localizations.dart";
import "package:material_ui/material_ui.dart";

AppBar appBar(BuildContext context) {
  return AppBar(
    backgroundColor: Theme.of(context).colorScheme.inversePrimary,
    title: Text(AppLocalizations.of(context)!.title),
  );
}