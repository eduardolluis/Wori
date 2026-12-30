import 'package:material_ui/material_ui.dart';
import 'package:wori/core/theme.dart';
import 'package:wori/features/chat/presentation/pages/message_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: AppTheme.darkTheme,
      home: MessagePage(name: "Eduardo"),
    );
  }
}
