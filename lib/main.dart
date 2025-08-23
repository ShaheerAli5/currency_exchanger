import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/converter_controller.dart';
import 'pages/converter_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CurrencyApp());
}

class CurrencyApp extends StatelessWidget {
  const CurrencyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ConverterController()..init(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Currency Exchanger',
        themeMode: ThemeMode.system,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
          useMaterial3: true,
        ),
        darkTheme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.blue,
            brightness: Brightness.dark,
          ),
          useMaterial3: true,
        ),
        home: const ConverterPage(),
      ),
    );
  }
}
