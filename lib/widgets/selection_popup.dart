import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void showSelectionPopup(
  BuildContext context,
  String title,
  List<String> options,
  Function(String) onSave,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Column(mainAxisSize: .min, children: [
          for (String s in options) MaterialButton(
            child: Text(s),
            onPressed: () {
              Navigator.of(context).pop();
              onSave(s);
            },
          ),
        ]),
        actions: [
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
