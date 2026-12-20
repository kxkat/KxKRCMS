import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void showSelectionListPopup<T>(
  BuildContext context,
  String title,
  List<T> options,
  List<T> selected,
  int? maxSelectable,
  Function(List<T>) onSave,
) {
  List<T> currentSelected = List.from(selected);

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return AlertDialog(
            title: Text(title),
            content: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: options.map((t) {
                        return Padding(
                          padding: EdgeInsets.zero,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              SizedBox(
                                width: 24,
                                height: 24,
                                child: Checkbox(
                                  visualDensity: VisualDensity.compact,
                                  value: currentSelected.contains(t),
                                  onChanged: (b) {
                                    setState(() {
                                      if (b == true) {
                                        if (maxSelectable == null ||
                                            currentSelected.length <
                                                maxSelectable) {
                                          currentSelected.add(t);
                                        }
                                      } else {
                                        currentSelected.remove(t);
                                      }
                                    });
                                  },
                                ),
                              ),
                              Text(t.toString()),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: currentSelected
                          .map((t) => Text(t.toString()))
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
            actions: [
              MaterialButton(
                child: Text(AppLocalizations.of(context)!.btnCancel),
                onPressed: () => Navigator.of(context).pop(),
              ),
              MaterialButton(
                child: Text(AppLocalizations.of(context)!.btnSave),
                onPressed: () {
                  Navigator.of(context).pop();
                  onSave(List.from(currentSelected));
                },
              ),
            ],
          );
        },
      );
    },
  );
}
