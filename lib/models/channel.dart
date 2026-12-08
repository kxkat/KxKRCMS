
enum ChannelMode {
  FM,
  NFM,
  AM,
  DMR,
}

class Channel {
  int id;
  String name;
  String rxFreq;
  String txFreq;
  ChannelMode mode;
  String rxSqlSig;
  String txSqlSig;
  double power;
  bool txEnable;
  String comment;

  Channel({
    required this.id,
    required this.name,
    required this.rxFreq,
    required this.txFreq,
    required this.mode,
    required this.rxSqlSig,
    required this.txSqlSig,
    required this.power,
    required this.txEnable,
    required this.comment,
  });
}

List<Channel> channelList = [];