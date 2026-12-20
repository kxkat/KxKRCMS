import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/models/channel.dart';
import 'package:kxkrcms/models/global_channel_list.dart';
import 'package:kxkrcms/widgets/app_bar.dart';
import 'package:kxkrcms/widgets/global_channel_list_widget.dart';
import 'package:kxkrcms/widgets/global_zone_list_widget.dart';
import 'package:kxkrcms/widgets/global_radio_list_widget.dart';
import 'package:kxkrcms/widgets/text_edit_popup.dart';
import 'package:material_ui/material_ui.dart';

/// A widget that provides a management interface for channels, zones, and radios.
///
/// This page displays a set of navigation tabs that allow users to switch between
/// different management modules. It uses a [DefaultTabController] to manage the
/// state of the [TabBar] and [TabBarView].
class ManagementPage extends StatefulWidget {
  /// Creates a [ManagementPage] widget.
  const ManagementPage({super.key});

  /// Creates a [State] subclass for [ManagementPage].
  @override
  State<ManagementPage> createState() => _ManagementPageState();
}

/// The state for the [ManagementPage] widget.
class _ManagementPageState extends State<ManagementPage> {
  /// Builds the widget tree for the [ManagementPage].
  @override
  Widget build(BuildContext context) {
    /// Builds the [TabBar] widget with navigation tabs for channels, zones, and radios.
    var tabBar = TabBar(
      indicatorSize: .tab,
      indicatorColor: Theme.of(context).cardColor,
      indicatorWeight: 2,
      tabs: [
        Tab(icon: Text(AppLocalizations.of(context)!.btnManageChannels)),
        Tab(icon: Text(AppLocalizations.of(context)!.btnManageZones)),
        Tab(icon: Text(AppLocalizations.of(context)!.btnManageRadios)),
      ]
    );
    /// Builds the [TabBarView] widget containing the content for each tab.
    /// Each tab view is wrapped in its own [Scaffold] to provide individual
    /// floating action buttons.
    var tabBarView = TabBarView(
      physics: const NeverScrollableScrollPhysics(),
      children: [
        /// The page and add button for channels
        Scaffold(
          body: GlobalChannelListWidget(),
          floatingActionButton: IconButton.filled(
            onPressed: () {
              showTextEditPopup(
                context,
                AppLocalizations.of(context)!.pptSetChannelName,
                '',
                (n) {
                  String? name = Channel.validateName(n);
                  if (name == null || GlobalChannelList.get().containsChannelName(name)) return;
                  setState(() => GlobalChannelList.get().addChannel(Channel(
                    name: name,
                    rxFreq: '',
                    txFreq: '',
                    mode: ChannelMode.FM, 
                    rxSqlSig: null,
                    txSqlSig: null,
                    power: 0,
                    txEnable: false,
                    note: 'A new channel' // TODO
                  )));
                },
              );
            },
            icon: Icon(Icons.add_box_outlined),
          ),
        ),
        /// The page and add button for zones
        Scaffold(
          body: GlobalZoneListWidget(),
          floatingActionButton: IconButton.filled(
            onPressed: () {
              print("B");
            },
            icon: Icon(Icons.add_box_outlined),
          ),
        ),
        /// The page and add button for radios
        Scaffold(
          body: GlobalRadioListWidget(),
          floatingActionButton: IconButton.filled(
            onPressed: () {
              print("C");
            },
            icon: Icon(Icons.add_box_outlined),
          ),
        ),
      ],
    );
    /// Combines the [TabBar] and [TabBarView] into a single layout managed
    /// by a [DefaultTabController].
    Widget tabController = DefaultTabController(
      length: 3,
      child: Column(
        mainAxisSize: .min,
        children: [
          tabBar,
          Expanded(child: tabBarView),
        ],
      ),
    );
    return Scaffold(
      /// The top application bar.
      appBar: appBar(context),
      /// The main body containing the tabbed navigation interface.
      body: tabController,
    );
  }
}

