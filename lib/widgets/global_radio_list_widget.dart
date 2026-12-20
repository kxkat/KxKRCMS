
import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/global_radio_list.dart';
import 'package:kxkrcms/models/global_zone_list.dart';
import 'package:kxkrcms/models/radio_unit.dart';
import 'package:kxkrcms/models/zone.dart';
import 'package:kxkrcms/utility/save_load.dart';
import 'package:kxkrcms/widgets/confirm_popup.dart';
import 'package:kxkrcms/widgets/selection_list_popup.dart';
import 'package:kxkrcms/widgets/table_widget.dart';
import 'package:kxkrcms/widgets/text_edit_popup.dart';
import 'package:material_ui/material_ui.dart';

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
      "EXPORT",
      "DELETE",
    ];// TODO
    List<int> flex = [1, 2, 2, 1, 4, 1, 1];

    return TableWidget<RadioUnit>(
      header: header,
      flex: flex,
      tableItems: GlobalRadioList.get().radioList,
      rowBuilder: (r) => [
        CellData(text: (GlobalRadioList.get().getRadioIndex(r) + 1).toString()),
        CellData(
          text: r.name,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetRadioName,
            r.name,
            (n) {
              setState(() => GlobalRadioList.get().containsRadioName(n)? r.name = r.name : r.name = n);
            })
        ),
        CellData(text: r.type.name),
        CellData(
          text: "${r.zones.length} / ${r.maxZones}",
          onPressed: () => showSelectionListPopup<String>(
            context,
            "TODO title",
            [ for (Zone z in GlobalZoneList.get().zoneList) z.name ],
            [ for (Zone z in r.zones) z.name ],
            Zone.numChannels,
            (zl) {
              List<Zone> zones = [];
              for (String zn in zl) zones.add(GlobalZoneList.get().getZoneByName(zn)!);
              setState(() => r.zones = zones);
            },
          )),
        CellData(
          text: r.note,
          onPressed: () => showTextEditPopup(
            context,
            AppLocalizations.of(context)!.pptSetRadioName,
            r.note,
            (n) {
              setState(() => r.note = n);
            })
        ),
        CellData(
          text: AppLocalizations.of(context)!.btnPptClick,
          onPressed: (){
            List<ExportableContent> files = r.exportFiles();
            for (ExportableContent f in files) {
              saveFile(f.value, f.name);
            }
          },
        ),
        CellData(
          text: '[X]',
          onPressed: () => showConfirmPopup(
            context,
            AppLocalizations.of(context)!.pptRadioConfirmDelete,
            () => setState(() => GlobalRadioList.get().delete(r)),
          )
        ),
      ],
    );
  }
}
