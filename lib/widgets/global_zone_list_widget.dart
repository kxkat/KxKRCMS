
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:material_ui/material_ui.dart';

class GlobalZoneListWidget extends StatefulWidget {
  const GlobalZoneListWidget({super.key});

  @override
  State<GlobalZoneListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<GlobalZoneListWidget> {

  @override
  Widget build(BuildContext context) {
    List<Widget> header = [
      TableWidget.cellTextHeader("ID"),
      TableWidget.cellTextHeader("NAME"),
      TableWidget.cellTextHeader("# CHANNELS"),
      TableWidget.cellTextHeader("COMMENT"),
    ];// TODO
    List<int> flex = [1, 2, 1, 4];
    List<List<Widget>> tableItems = [];
    for (Zone z in GlobalZoneList.get().zoneList) {
      tableItems.add([
        TableWidget.cellText((GlobalZoneList.get().getZoneIndex(z) + 1).toString()),
        TableWidget.cellText(z.name),
        TableWidget.cellText("${z.channels.length} / ${Zone.numChannels}"),
        TableWidget.cellText(z.note),
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
