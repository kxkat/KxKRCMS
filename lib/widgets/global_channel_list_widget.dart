
import 'package:material_ui/material_ui.dart';
import '/widgets/channel_list_widget.dart';
import '/models/channel.dart';
import '/models/global_channel_list.dart';

class GlobalChannelListWidget extends StatefulWidget {
  const GlobalChannelListWidget({super.key});

  @override
  State<GlobalChannelListWidget> createState() => _GlobalChannelList();
}

class _GlobalChannelList extends State<GlobalChannelListWidget> {

  Widget rowWidget(Widget child) {
    return Container(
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
    child: child);
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (Channel c in GlobalChannelList.get().channelList) rowWidget(ChannelListWidget(channel: c))
    ]);
  }
}
