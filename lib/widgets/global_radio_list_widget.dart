
import 'package:kxkrcms/models/global_radio_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';
import 'package:kxkrcms/utility/save_load.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:material_ui/material_ui.dart';

class GlobalRadioListWidget extends StatefulWidget {
  const GlobalRadioListWidget({super.key});

  @override
  State<GlobalRadioListWidget> createState() => _GlobalRadioList();
}

class _GlobalRadioList extends State<GlobalRadioListWidget> {

  @override
  Widget build(BuildContext context) {
    List<Widget> header = [
      TableWidget.cellTextHeader("ID"),
      TableWidget.cellTextHeader("NAME"),
      TableWidget.cellTextHeader("TYPE"),
      TableWidget.cellTextHeader("# ZONES"),
      TableWidget.cellTextHeader("COMMENT"),
      TableWidget.cellTextHeader("EXPORT"),
    ];// TODO
    List<int> flex = [1, 2, 2, 1, 4, 1];
    List<List<Widget>> tableItems = [];
    for (RadioUnit r in GlobalRadioList.get().radioList) {
      tableItems.add([
        TableWidget.cellText((GlobalRadioList.get().getRadioIndex(r) + 1).toString()),
        TableWidget.cellText(r.name),
        TableWidget.cellText(r.type.name),
        TableWidget.cellText("${r.zones.length} / ${r.maxZones}"),
        TableWidget.cellText(r.note),
        TextButton(
          onPressed: (){
            List<ExportableContent> files = r.exportFiles();
            for (ExportableContent f in files) {
              saveFile(f.value, f.name);
            }
          },
          style: TextButton.styleFrom(
            padding: .all(3),
            minimumSize: .zero,
            shape: RoundedRectangleBorder(borderRadius: .all(.zero)),
            backgroundColor: Theme.of(context).colorScheme.primary,
            foregroundColor: Theme.of(context).canvasColor,
          ),
          child: TableWidget.cellTextHeader("EXPORT"), // TODO
        ),
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
