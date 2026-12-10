import 'channel.dart';

class GlobalListNode {
  GlobalListNode? prev;
  GlobalListNode? next;
  Channel channel;

  new({
    required this.prev,
    required this.next,
    required this.channel,
  });

  bool delete() {
    if (prev != null) prev!.next = next;
    if (next != null) next!.prev = prev;
    return true;
  }
}

class GlobalChannelList {

}