
import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/global_radio_list.dart';
import 'package:kxkrcms/models/radio.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:material_ui/material_ui.dart';
import '/models/channel.dart';
import '/models/global_channel_list.dart';

class GlobalRadioListWidget extends StatefulWidget {
  const GlobalRadioListWidget({super.key});

  @override
  State<GlobalRadioListWidget> createState() => _GlobalRadioList();
}

class _GlobalRadioList extends State<GlobalRadioListWidget> {

  @override
  Widget build(BuildContext context) {
    List<String> header = [
      "ID",
      "NAME",
      "TYPE",
      "# ZONES",
      "COMMENT",
    ];// TODO
    List<int> flex = [1, 2, 2, 1, 4];
    List<List<String>> tableItems = [];
    for (Radio r in GlobalRadioList.get().radioList) {
      tableItems.add([
        (GlobalRadioList.get().getRadioIndex(r) + 1).toString(),
        r.name,
        r.type,
        "${r.zones.length} / ${r.maxZones}",
        z.note,
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
