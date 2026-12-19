import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/widgets/app_bar.dart';
import 'package:kxkrcms/widgets/global_channel_list_widget.dart';
import 'package:kxkrcms/widgets/global_zone_list_widget.dart';
import 'package:kxkrcms/widgets/global_radio_list_widget.dart';
import 'package:material_ui/material_ui.dart';

/// Represents the different types of views available in the management interface.
enum ManagementViewType {
  channel,
  /// The view for managing geographical or logical zones.
  zone,
  /// The view for managing individual radio units.
  radio
}

/// A widget that provides a management interface for channels, zones, and radios.
///
/// This page displays a set of navigation tabs that allow users to switch between
/// different management modules.
class ManagementPage extends StatefulWidget {
  /// Creates a [ManagementPage] widget.
  const ManagementPage({super.key});

  /// Creates a [State] subclass for [ManagementPage].
  @override
  State<ManagementPage> createState() => _ManagementPageState();
}

/// The state for the [ManagementPage] widget.
class _ManagementPageState extends State<ManagementPage> {
  /// The currently active management view.
  ManagementViewType _viewType = ManagementViewType.channel;

  /// Switches the current active view and updates the UI.
  ///
  /// [viewType] is the new view to display.
  void switchView(ManagementViewType viewType) {
    setState(() {
      _viewType = viewType;
    });
  }

  /// Builds the widget tree for the [ManagementPage].
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// The top application bar.
      appBar: appBar(context),
      /// A horizontal row of buttons used to navigate between management views.
      body: DefaultTabController(
        length: ManagementViewType.values.length,
        child: Column(
          mainAxisSize: .min,
          children: [
            TabBar(
              indicatorSize: .tab,
              indicatorColor: Theme.of(context).cardColor,
              indicatorWeight: 2,
              tabs: [
                Tab(icon: Text(AppLocalizations.of(context)!.btnManageChannels)),
                Tab(icon: Text(AppLocalizations.of(context)!.btnManageZones)),
                Tab(icon: Text(AppLocalizations.of(context)!.btnManageRadios)),
              ]
            ),
            Expanded(child: TabBarView(
              physics: const NeverScrollableScrollPhysics(),
              children: [
                GlobalChannelListWidget(),
                GlobalZoneListWidget(),
                GlobalRadioListWidget(),
              ]
            ))
          ],
        )
      ),
    );
  }
}
