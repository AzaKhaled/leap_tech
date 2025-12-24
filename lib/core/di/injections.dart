import 'package:leaptech/core/utils/cubit/home_cubit.dart';
import 'package:get_it/get_it.dart';

final sl = GetIt.instance;

Future<void> initInjections() async {
  sl.registerFactory(() => HomeCubit());
}
