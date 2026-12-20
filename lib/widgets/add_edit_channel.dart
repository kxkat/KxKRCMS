import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void showAddEditChannel(
  BuildContext context,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("TODO TITLE"),
        content: Text("TODO CONTENT"),
        actions: [
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnSave),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnCancel),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}