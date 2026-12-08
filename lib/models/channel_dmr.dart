
import 'channel.dart';

abstract class ChannelExtra {

}

class ChannelDMR extends Channel {
  String dmrID;
  String dmrTG;
  int dmrTS;

  ChannelDMR({
    required super.id,
    required super.name,
    required super.rxFreq,
    required super.txFreq,
    required super.mode,
    required super.rxSqlSig,
    required super.txSqlSig,
    required super.power,
    required super.txEnable,
    required super.comment,
    
    required this.dmrID,
    required 
  });


}