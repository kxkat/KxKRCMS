import 'package:material_ui/material_ui.dart';

/// A widget that displays data in a tabular format with custom flex proportions for columns.
///
/// It features a header row with bold text and a body that is horizontally scrollable
/// within each cell if the content exceeds the available width.
class TableWidget extends StatelessWidget {
  /// The data to be displayed in the table body, where each inner list represents a row.
  final List<List<String>> tableItems;

  /// The labels for the header row.
  final List<String> header;

  /// The flex factors for each column to control their relative widths.
  final List<int> flex;

  const TableWidget({
    super.key,
    required this.tableItems,
    required this.header,
    required this.flex,
  });

  /// Helper to build a standard text widget for table cells.
  Text _cellText(String str) {
    return Text(str, maxLines: 1, softWrap: false);
  }

  /// Helper to build a bold text widget for table headers.
  RichText _cellTextHeader(String str) {
    return RichText(text: TextSpan(
      text: str,
      style: const TextStyle(fontWeight: FontWeight.bold)),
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
        child: _cellTextHeader(header[i])
      ));
    }

    // Build the body rows widgets.
    List<List<Widget>> rowWidgets = [];
    for (int i = 0; i < tableItems.length; i++) {
      List<Widget> tempList = [];
      for (int j = 0; j < tableItems[i].length && j < header.length && j < flex.length; j++) {
        tempList.add(_buildCell(
          context: context,
          flex: flex[j],
          child: _cellText(tableItems[i][j])
        ));
      }
      rowWidgets.add(tempList);
    }

    return Column(children: [
      // Header Row
      Row(children: headerWidgets),
      // Body Rows (Scrollable vertically if content overflows)
      Expanded(child: SingleChildScrollView(child: Column(children: [
        for (List<Widget> ws in rowWidgets) Row(children: ws)
      ])))
    ]);
  }

  /// Builds an individual table cell with a border and flex-based width.
  Widget _buildCell({
    required BuildContext context,
    required int flex,
    required Widget child
  }) {
    BorderSide border = BorderSide(
      color: Theme.of(context).colorScheme.primary,
      width: 1,
    );
    BorderSide borderBottom = BorderSide(
      color: Theme.of(context).colorScheme.primary,
      width: 2,
    );
    return Expanded(
      flex: flex,
      child: Container(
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
          child: child,
        ),
      ),
    );
  }
}

