
import 'package:flutter/widgets.dart';
import '/widgets/channel_list_widget.dart';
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
    return Column(children: [
      for (Channel c in GlobalChannelList.get().channelList) ChannelListWidget(channel: c)
    ]);
  }
}