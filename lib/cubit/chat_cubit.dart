import 'package:flutter_bloc/flutter_bloc.dart';

class ChatCubit extends Cubit<String> {
  ChatCubit() : super('');
  void search(String text) {
    emit(text.toLowerCase());
  }
}
