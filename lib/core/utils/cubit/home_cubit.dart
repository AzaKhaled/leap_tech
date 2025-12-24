import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:leaptech/core/utils/cubit/home_state.dart';
import 'package:leaptech/main.dart';


HomeCubit get homeCubit => HomeCubit.get(navigatorKey.currentContext!);

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit() : super(HomeInitialState());

  static HomeCubit get(BuildContext context) => BlocProvider.of(context);

  List<String> items = [];
  final Box _box = Hive.box('items');

  void getData() {
    items = _box.values.cast<String>().toList();
    emit(HomeGetSuccessState());
  }

  void addItem(String item) {
    _box.add(item);
    getData();
  }

  void deleteItem(int index) {
    _box.deleteAt(index);
    getData();
  }
}
