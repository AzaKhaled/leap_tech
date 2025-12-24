import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:leaptech/core/di/injections.dart';
import 'package:leaptech/core/utils/constants/my_bloc_observer.dart';
import 'package:leaptech/core/utils/constants/routes.dart';
import 'package:leaptech/core/utils/cubit/home_cubit.dart';
import 'package:leaptech/core/utils/cubit/home_state.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initInjections();
  await Hive.initFlutter();
  await Hive.openBox('items');
  Bloc.observer = MyBlocObserver();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<HomeCubit>()..getData(),
      child: BlocBuilder<HomeCubit, HomeStates>(
        builder: (context, state) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            routes: Routes.routes,
            initialRoute: Routes.home,
            navigatorKey: navigatorKey,
          );
        },
      )
    );
  }
}
