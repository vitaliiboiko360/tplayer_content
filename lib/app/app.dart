import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/page_main/page_main.dart';
import 'package:tplayer_content/theme/page_theme_info.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AudioBloc())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'tplayer content editor',
        theme: ThemeData(
          colorScheme: .fromSeed(
            seedColor: const Color(0xFF85CED1), // const Color(0xFF3A9AB7),
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const PageMain(),
          '/theme': (context) => const PageThemeInfo(),
        },
      ),
    );
  }
}
