import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void showTextEditPopup(
  BuildContext context,
  String title,
  String? initialValue,
  Function(String) onSave,
) {
  String text = initialValue??'';
  var focusNode = FocusNode();
  Widget textField = TextFormField(
    initialValue: initialValue,
    onChanged: (value) => text = value,
    focusNode: focusNode,
  );
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        content: Column(mainAxisSize: .min, children: [
          textField,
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
              Navigator.of(context).pop();
              onSave(text);
            },
          ),
        ],
      );
    },
  );
  focusNode.requestFocus();
}
