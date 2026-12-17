import 'package:kxkrcms/l10n/app_localizations.dart';
import 'package:kxkrcms/widgets/app_bar.dart';
import 'package:kxkrcms/widgets/tab_button.dart';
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
      body: Row(
        children: [
          /// Button to navigate to channel management.
          Expanded(
            child: tabButton(
            context: context,
            onPressed: () => switchView(ManagementViewType.channel),
            child: Text(AppLocalizations.of(context)!.btnManageChannels),
              activeTab: _viewType == ManagementViewType.channel,
            ),
          ),
          /// Button to navigate to zone management.
          Expanded(
            child: tabButton(
            context: context,
            onPressed: () => switchView(ManagementViewType.zone),
            child: Text(AppLocalizations.of(context)!.btnManageZones),
              activeTab: _viewType == ManagementViewType.zone,
            ),
          ),
          /// Button to navigate to radio management.
          Expanded(
            child: tabButton(
            context: context,
            onPressed: () => switchView(ManagementViewType.radio),
            child: Text(AppLocalizations.of(context)!.btnManageRadios),
              activeTab: _viewType == ManagementViewType.radio,
            ),
          ),
        ],
      ),
    );
  }
}