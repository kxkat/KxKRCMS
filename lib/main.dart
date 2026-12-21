import 'package:kittkatflutterlibrary/kittkatflutterlibrary.dart';
import 'package:kxkrcms/utility/before_unload.dart';
import 'package:kxkrcms/utility/save_load.dart';
import 'package:kxkrcms/widgets/app_bar.dart';
import 'package:kxkrcms/pages/management_page.dart';
import 'package:material_ui/material_ui.dart';
import 'l10n/app_localizations.dart';

void main() {
  // WidgetsFlutterBinding.ensureInitialized();
  // Aspect.aspectWidth = 3;
  // Aspect.aspectHeight = 4;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: const TextScaler.linear(1.25)
          ),
          child: child!
        );
      },
      title: "KxKRCMS",
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: [
        Locale('en'),
      ],
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: .dark)),
      home: const HomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    WebExitWarning.enable();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBar(context),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(onPressed: () => Navigator.push(context, genRoute(ManagementPage())), child: Text(AppLocalizations.of(context)!.btnManageView)),
            ElevatedButton(onPressed: () => saveToFile(), child: Text(AppLocalizations.of(context)!.btnSaveToFile)),
            ElevatedButton(onPressed: () => loadFromFile().then((value) => setState((){})), child: Text(AppLocalizations.of(context)!.btnLoadFromFile)),
            const Text('You have pushed the button this many times:'),
          ],
        ),
      ),
    );
  }
}
