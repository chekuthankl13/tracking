import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:tracking/core/di/di.dart';

import 'package:tracking/feature/tracking/presentation/cubit/tracking_cubit.dart';
import 'package:tracking/feature/tracking/presentation/page/tracking_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await initDependency();
  // final repository = TrackingRepositoryImpl(
  //   dbHelper: TrackingDbHelper.instance,
  //   remote: TrackingRemoteDataSourceImpl(firestore: FirebaseFirestore.instance),
  // );
  runApp(MainApp(
    
    // repository: repository
    ));
}

class MainApp extends StatelessWidget {
  // final TrackingRepositoryImpl repository;
  const MainApp({super.key, 
  // required this.repository
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        appBarTheme: const AppBarTheme(centerTitle: false),
        cardTheme: CardThemeData(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      home: BlocProvider(
        create: (_) => sl<TrackingCubit>()
          
        ..init(),
        child: const TrackingPage(),
      ),
    );
  }
}
