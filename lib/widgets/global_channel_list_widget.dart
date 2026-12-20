import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:kxkrcms/widgets/text_edit_popup.dart';
import 'package:material_ui/material_ui.dart';
import '/models/channel.dart';
import '/models/global_channel_list.dart';

class GlobalChannelListWidget extends StatefulWidget {
  const GlobalChannelListWidget({super.key});

  @override
  State<GlobalChannelListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<GlobalChannelListWidget> {

  List<int> flex = [1, 2, 2, 2, 1, 2, 2, 1, 1, 4];
  List<String> header = [
    "ID",
    "NAME",
    "RX FREQ",
    "TX FREQ",
    "MODE",
    "RX SQL",
    "TX SQL",
    "POWER",
    "TX?",
    "COMMENT",
  ]; // TODO

  @override
  Widget build(BuildContext context) {
    return TableWidget<Channel>(
      header: header,
      flex: flex,
      tableItems: GlobalChannelList.get().channelList,
      rowBuilder: (c) => [
        CellData(text: (GlobalChannelList.get().getChannelIndex(c) + 1).toString()),
        CellData(
          text: c.name,
          onPressed: () => showTextEditPopup(context, c, c.name, (n) => setState(() => c.name = n))
        ),
        CellData(text: c.rxFreq),
        CellData(text: c.txFreq),
        CellData(text: c.mode.name),
        CellData(text: c.rxSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.rxSqlSig!.type.name.toUpperCase()}-${c.rxSqlSig!.value}"),
        CellData(text: c.txSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.txSqlSig!.type.name.toUpperCase()}-${c.txSqlSig!.value}"),
        CellData(text: '${c.power}w'),
        CellData(text: c.txEnable ? "Y" : "N"),
        CellData(text: c.note),
      ]
    );
  }
}

