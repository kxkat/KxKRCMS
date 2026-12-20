
import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:material_ui/material_ui.dart';
import '/models/channel.dart';
import '/models/global_channel_list.dart';

class GlobalChannelListWidget extends StatefulWidget {
  const GlobalChannelListWidget({super.key});

  @override
  State<GlobalChannelListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<GlobalChannelListWidget> {

  @override
  Widget build(BuildContext context) {
    List<Widget> header = [
      TableWidget.cellTextHeader("ID"),
      TableWidget.cellTextHeader("NAME"),
      TableWidget.cellTextHeader("RX FREQ"),
      TableWidget.cellTextHeader("TX FREQ"),
      TableWidget.cellTextHeader("MODE"),
      TableWidget.cellTextHeader("RX SQL"),
      TableWidget.cellTextHeader("TX SQL"),
      TableWidget.cellTextHeader("TX?"),
      TableWidget.cellTextHeader("COMMENT"),
    ]; // TODO
    List<int> flex = [1, 2, 2, 2, 1, 2, 2, 1, 4];
    List<List<Widget>> tableItems = [];
    for (Channel c in GlobalChannelList.get().channelList) {
      tableItems.add([
        TableWidget.cellText((GlobalChannelList.get().getChannelIndex(c) + 1).toString()),
        TableWidget.cellText(c.name),
        TableWidget.cellText(c.rxFreq),
        TableWidget.cellText(c.txFreq),
        TableWidget.cellText(c.mode.name.toUpperCase()),
        TableWidget.cellText(c.rxSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.rxSqlSig!.type.name.toUpperCase()}-${c.rxSqlSig!.value}"),
        TableWidget.cellText(c.txSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.txSqlSig!.type.name.toUpperCase()}-${c.txSqlSig!.value}"),
        TableWidget.cellText(c.txEnable ? "Y" : "N"), // TODO
        TableWidget.cellText(c.note),
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
