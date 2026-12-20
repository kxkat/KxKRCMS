import 'package:material_ui/material_ui.dart';

/// A widget that displays data in a tabular format with custom flex proportions for columns.
///
/// It features a header row with bold text and a body that is horizontally scrollable
/// within each cell if the content exceeds the available width.
class TableWidget extends StatelessWidget {
  /// The data to be displayed in the table body, where each inner list represents a row.
  final List<List<Widget>> tableItems;

  /// The labels for the header row.
  final List<Widget> header;

  /// The flex factors for each column to control their relative widths.
  final List<int> flex;

  const TableWidget({
    super.key,
    required this.tableItems,
    required this.header,
    required this.flex,
  });

  /// Helper to build a standard text widget for table cells.
  static Widget cellText(String str, [Function()? onPressed]) {
    Widget child = Container(
      padding: .all(5),
      child: Text(str, maxLines: 1, softWrap: false));
    if (onPressed == null) {
      return child;
    }
    return GestureDetector(
      onTap: onPressed,
      child: child,
    );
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
        child: header[i]
      ));
    }

    return Column(children: [
      // Header Row
      Row(children: headerWidgets),
      // Body Rows (Optimized with ListView.builder for performance)
      Expanded(
        child: ListView.builder(
          itemCount: tableItems.length,
          itemBuilder: (context, index) {
            List<Widget> rowWidgets = [];
            for (int j = 0; j < tableItems[index].length && j < header.length && j < flex.length; j++) {
              rowWidgets.add(_buildCell(
                context: context,
                flex: flex[j],
                child: tableItems[index][j]
              ));
            }
            return Row(children: rowWidgets);
          },
        ),
      ),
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

