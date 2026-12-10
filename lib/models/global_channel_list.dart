import 'channel.dart';

/// A node in the global channel list
class GlobalListNode {
  /// The previous node
  GlobalListNode? prev;
  /// The next node
  GlobalListNode? next;
  /// The channel contained in this node
  Channel channel;

  new({
    required this.prev,
    required this.next,
    required this.channel,
  });

  bool delete() {
    if (prev != null) prev!.next = next;
    if (next != null) next!.prev = prev;
    // TODO remove from zones as well!!
    return true;
  }
}

/// The list (linked) of all channels
class GlobalChannelList {
  GlobalListNode? first;
  int length = 0;

  new({
    required this.first,
    required this.length,
  });

  bool delete(GlobalListNode node) {
    if (first == node) first = node.next;
    return node.delete();
  }

  factory GlobalChannelList.fromJson(List<dynamic> json) {
    // Variables to create instance
    GlobalListNode? f;
    GlobalListNode? pnode;
    int l = 0;

    // For every node in the list from json
    for (dynamic cj in json) {
      Channel ch = Channel.fromJson(cj);
      GlobalListNode node = GlobalListNode(prev: null, next: null, channel: cj);
      // If f is null, set this as the first node.
      f ??= node;
      // If there is a previous node, set its next to this node.
      if (pnode != null)  pnode.next = node;
      // Set the nodes previous pointer
      node.prev = pnode;
      // Update the previous node
      pnode = node;
      // Update length
      l++;
    }

    return GlobalChannelList(first: f, length: l);
  }

  List<dynamic> toJson() {
    if (first == null) return [];
    List<Object> list = [];
    GlobalListNode? n = first;
    while (n != null) {
      list.add(n.channel.toJson());
      n = n.next;
    }
    return list;
  }
}


