
import 'package:material_ui/material_ui.dart';

ElevatedButton tabButton({required BuildContext context, required void Function()? onPressed, required Widget child, required bool activeTab}) {
  return ElevatedButton(
    style: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(
        Theme.of(context).colorScheme.onPrimaryContainer
      ),
      backgroundColor: WidgetStatePropertyAll(
        activeTab
        ? Theme.of(context).colorScheme.primaryContainer
        : Theme.of(context).colorScheme.onSecondary),
    ),

    onPressed: activeTab ? (){} : onPressed,
    child: child
  );
}