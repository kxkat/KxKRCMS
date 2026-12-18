
import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:material_ui/material_ui.dart';
import '/models/channel.dart';
import '/models/global_channel_list.dart';

class GlobalZoneListWidget extends StatefulWidget {
  const GlobalZoneListWidget({super.key});

  @override
  State<GlobalZoneListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<GlobalZoneListWidget> {

  @override
  Widget build(BuildContext context) {
    List<String> header = [
      "ID",
      "NAME",
      "# CHANNELS",
      "COMMENT",
    ];// TODO
    List<int> flex = [1, 2, 1, 4];
    List<List<String>> tableItems = [];
    for (Zone z in GlobalZoneList.get().zoneList) {
      tableItems.add([
        (GlobalZoneList.get().getZoneIndex(z) + 1).toString(),
        z.name,
        "${z.channels.length} / ${Zone.maxSize}",
        z.note,
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
