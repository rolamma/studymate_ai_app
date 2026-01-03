import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';
import 'core/theme/app_theme.dart';

import 'viewmodel/cubits/auth_cubit.dart';
import 'viewmodel/cubits/ai_cubit.dart';
import 'viewmodel/cubits/projects_cubit.dart';
import 'viewmodel/cubits/chat_cubit.dart';

import 'view/screens/welcome/welcome_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthCubit()),
        BlocProvider(create: (_) => AICubit()),
        BlocProvider(create: (_) => ProjectsCubit()),
        BlocProvider(create: (_) => ChatCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        home: const WelcomeView(),
      ),
    );
  }
}
