import 'package:flutter_bloc/flutter_bloc.dart';

class OrderCubit extends Cubit<String>{
  OrderCubit(): super('All');
  void select(String status) => emit (status);
}