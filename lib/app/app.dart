import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tplayer_content/audio/audio.dart';
import 'package:tplayer_content/page_main/page_main.dart';

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => AudioBloc())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'tplayer content editor',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const PageMain(),
      ),
    );
  }
}
