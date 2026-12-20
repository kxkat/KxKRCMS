import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/channel.dart';
import 'package:material_ui/material_ui.dart';

void showTextEditPopup(
  BuildContext context,
  Channel? channel,
  String? initialValue,
  Function(String) onSave,
) {
  String text = "";
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("TODO TITLE"),
        content: Column(mainAxisSize: .min, children: [
          Text("TODO Edit Channel"),
          TextFormField(
            initialValue: initialValue,
            onChanged: (value) => text = value
          ),
        ]),
        actions: [
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnCancel),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnSave),
            onPressed: () {
              onSave(text);
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    },
  );
}
