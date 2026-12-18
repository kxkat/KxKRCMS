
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
    List<String> header = [
      "ID",
      "NAME",
      "RX FREQ",
      "TX FREQ",
      "MODE",
      "RX SQL",
      "TX SQL",
      "TX?",
      "COMMENT",
    ]; // TODO
    List<int> flex = [1, 2, 2, 2, 1, 2, 2, 1, 4];
    List<List<String>> tableItems = [];
    for (Channel c in GlobalChannelList.get().channelList) {
      tableItems.add([
        (GlobalChannelList.get().getChannelIndex(c) + 1).toString(),
        c.name,
        c.rxFreq,
        c.txFreq,
        c.mode.name.toUpperCase(),
        c.rxSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.rxSqlSig!.type.name.toUpperCase()}-${c.rxSqlSig!.value}",
        c.txSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.txSqlSig!.type.name.toUpperCase()}-${c.txSqlSig!.value}",
        c.txEnable ? "Y" : "N", // TODO
        c.note,
      ]);
    }

    return TableWidget(tableItems: tableItems, header: header, flex: flex);
  }
}
