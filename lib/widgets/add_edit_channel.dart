import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/channel.dart';
import 'package:material_ui/material_ui.dart';

void showAddEditChannel(
  BuildContext context,
  Channel? channel,
) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text("TODO TITLE"),
        content: Column(children: [
          Text("TODO Edit Channel"),
          TextField(),
          TextField(),
        ]),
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