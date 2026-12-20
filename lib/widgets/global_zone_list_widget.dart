
import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:kxkrcms/widgets/confirm_popup.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:kxkrcms/widgets/text_edit_popup.dart';
import 'package:material_ui/material_ui.dart';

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
      "DELETE",
    ];// TODO
    List<int> flex = [1, 2, 1, 4, 1];

    return TableWidget<Zone>(
      header: header,
      flex: flex,
      tableItems: GlobalZoneList.get().zoneList,
      rowBuilder: (z) => [
        CellData(text: (GlobalZoneList.get().getZoneIndex(z) + 1).toString()),
        CellData(
          text: z.name,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetRadioName,
            z.name,
            (n) {
              setState(() => GlobalZoneList.get().containsZoneName(n)? z.name = z.name : z.name = n);
            })
        ),
        CellData(text: "${z.channels.length} / ${Zone.numChannels}"),
        CellData(
          text: z.note,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetRadioName,
            z.note,
            (n) {
              setState(() => z.note = n);
            })
        ),
        CellData(
          text: '[X]',
          onPressed: () => showConfirmPopup(
            context,
            AppLocalizations.of(context)!.pptZoneConfirmDelete,
            () => setState(() => GlobalZoneList.get().delete(z)),
          )
        ),
      ]
    );
  }
}
