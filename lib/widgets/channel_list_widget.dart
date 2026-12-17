import 'package:material_ui/material_ui.dart';

import '/models/channel.dart';
import '/models/global_channel_list.dart';

class ChannelListWidget extends StatefulWidget {
  final Channel channel;
  const ChannelListWidget({super.key, required this.channel});

  @override
  State<ChannelListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<ChannelListWidget> {
  @override
  Widget build(BuildContext context) {
    Channel c = widget.channel;
    return Row(
      children: [
        _buildCell(flex: 1, text: c.name),
        _buildCell(flex: 2, text: c.rxFreq),
        _buildCell(flex: 2, text: c.txFreq),
        _buildCell(flex: 2, text: c.rxSqlSig?.value ?? ""),
        _buildCell(flex: 2, text: c.txSqlSig?.value ?? ""),
        _buildCell(flex: 1, text: c.txEnable.toString()),
      ],
    );
  }

  Widget _buildCell({required int flex, required String text}) {
    return Expanded(
      flex: flex,
      child: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          border: Border(
            right: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 1,
            ),
            left: BorderSide(
              color: Theme.of(context).colorScheme.primary,
              width: 1,
            ),
          ),
        ),
        // SingleChildScrollView allows the text to be scrollable horizontally
        // if it exceeds the width of the Expanded area.
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Text(text, maxLines: 1, softWrap: false),
        ),
      ),
    );
  }
}
