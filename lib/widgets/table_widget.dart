import 'package:material_ui/material_ui.dart';

class CellData {
  final String text;
  final VoidCallback? onPressed;

  CellData({required this.text, this.onPressed});
}

/// A widget that displays data in a tabular format with custom flex proportions for columns.
///
/// It features a header row with bold text and a body that is horizontally scrollable
/// within each cell if the content exceeds the available width.
class TableWidget<T> extends StatelessWidget {
  /// The data to be displayed in the table body, where each inner list represents a row.
  final List<T> tableItems;

  /// The labels for the header row.
  final List<String> header;

  /// The flex factors for each column to control their relative widths.
  final List<int> flex;

  final List<CellData> Function(T) rowBuilder;

  const TableWidget({
    super.key,
    required this.tableItems,
    required this.header,
    required this.flex,
    required this.rowBuilder,
  });

  /// Helper to build a standard text widget for table cells.
  static Widget cellText(String str) {
    return Text(str, maxLines: 1, softWrap: false);
  }

  /// Helper to build a bold text widget for table headers.
  static Text cellTextHeader(String str) {
    return Text(
      str,
      style: TextStyle(fontWeight: FontWeight.bold),
      maxLines: 1,
      softWrap: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Build the header row widgets based on the provided header labels and flex values.
    List<Widget> headerWidgets = [];
    for (int i = 0; i < header.length && i < flex.length; i++) {
      headerWidgets.add(_buildCell(
        context: context,
        flex: flex[i],
        text: header[i]
      ));
    }

    return Column(children: [
      Material(color: Theme.of(context).highlightColor, child: Row(children: headerWidgets)),
      Expanded(
        child: ListView.builder(
          itemCount: tableItems.length,
          itemBuilder: (context, index) {
            List<CellData> rowData = rowBuilder(tableItems[index]);
            List<Widget> rowWidgets = [];
            for (int i = 0; i < rowData.length; i++) {
              rowWidgets.add(_buildCell(context: context, flex: flex[i], text: rowData[i].text, onPressed: rowData[i].onPressed));
            }
            return Material(
              color: index % 2 == 0? Theme.of(context).canvasColor : Theme.of(context).hoverColor,
              child: InkWell(onTap: (){}, hoverColor: Theme.of(context).highlightColor, child: Row(children: rowWidgets)));
          },
        ),
      ),
    ]);
  }

  /// Builds an individual table cell with a border and flex-based width.
  Widget _buildCell({
    required BuildContext context,
    required int flex,
    required String text,
    Function()? onPressed
  }) {
    BorderSide border = BorderSide(
      color: Theme.of(context).colorScheme.onSecondaryFixedVariant,
      width: 1,
    );
    BorderSide borderBottom = BorderSide(
      color: Theme.of(context).colorScheme.onSecondaryFixedVariant,
      width: 2,
    );

    Widget cellContainer = Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        border: Border(
          left: border,
          right: border,
          bottom: borderBottom,
        ),
      ),
      // SingleChildScrollView allows the text to be scrollable horizontally
      // if it exceeds the width of the Expanded area.
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: TableWidget.cellText(text),
      ),
    );
    
    Widget cell;
    if (onPressed == null) {
      cell = cellContainer;
    } else {
      cell = GestureDetector(
        onTap: onPressed,
        behavior: HitTestBehavior.opaque,
        child: cellContainer,
      );
    }
    
    return Expanded(
      flex: flex,
      child: cell
    );
  }
}

