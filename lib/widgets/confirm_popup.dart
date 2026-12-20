import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void showConfirmPopup(
  BuildContext context,
  String title,
  Function() onConfirm,
) {
  var focusNode = FocusNode();
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(title),
        actions: [
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnCancel),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          MaterialButton(
            child: Text(AppLocalizations.of(context)!.btnConfirm),
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm();
            },
          ),
        ],
      );
    },
  );
  focusNode.requestFocus();
}
