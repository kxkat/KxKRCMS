import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/widgets/confirm_popup.dart';
import 'package:kxkrcms/widgets/selection_popup.dart';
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

  List<int> flex = [1, 2, 2, 2, 1, 2, 2, 1, 1, 4, 1];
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
    "DELETE",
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
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelName,
            c.name,
            (n) {
              String? name = Channel.validateName(n);
              if (name == null || GlobalChannelList.get().getChannelByName(name) != null) return;
              setState(() => c.name = name);
            }),
        ),
        CellData(
          text: c.rxFreq,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelRxFreq,
            c.rxFreq,
            (f) {
              setState(() => c.rxFreq = f);
            })
        ),
        CellData(text: c.txFreq,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelTxFreq,
            c.txFreq,
            (f) {
              setState(() => c.txFreq = f);
            })
        ),
        CellData(
          text: c.mode.name,
          onPressed: () => showSelectionPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelMode,
            ChannelMode.values.asNameMap().keys.toList(),
            (s) {
              setState(() => c.mode = ChannelMode.values.asNameMap()[s]!);
            }),
        ),
        CellData(text: c.rxSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.rxSqlSig!.type.name.toUpperCase()}-${c.rxSqlSig!.value}"),
        CellData(text: c.txSqlSig == null
          ? AppLocalizations.of(context)!.pptNone
          : "${c.txSqlSig!.type.name.toUpperCase()}-${c.txSqlSig!.value}"),
        CellData(
          text: '${c.power.toStringAsFixed(1)}w',
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelPower,
            c.power.toStringAsFixed(1),
            (p) {
              setState(() => c.power = Channel.validatePower(p));
            })
        ),
        CellData(
          text: c.txEnable ? "Y" : "N",
          onPressed: () => showSelectionPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelTxEnable,
            ['ENABLE', 'DISABLE'],
            (s) {
              setState(() => c.txEnable = s == 'ENABLE'? true : false);
            }),
        ),
        CellData(
          text: c.note,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetChannelComment,
            c.note,
            (n) {
              setState(() => c.note = n);
            }),
        ),
        CellData(
          text: '[X]',
          onPressed: () => showConfirmPopup(
            context,
            AppLocalizations.of(context)!.pptChannelConfirmDelete,
            () => setState(() => GlobalChannelList.get().delete(c)),
          )
        ),
      ]
    );
  }
}

