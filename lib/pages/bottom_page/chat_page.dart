import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:plant_link/cubit/chat_cubit.dart';
import 'package:plant_link/models/chat_model.dart';
import 'package:plant_link/widgets/app_colors_widget.dart';
import 'package:plant_link/widgets/search_bar_widget.dart';

const List<ChatModel> dummyChats = [
  ChatModel(
    name: 'Green Garden Nursery',
    lastMessage: 'Yes the plant is available',
    time: '10:23 AM',
    isUnread: true,
  ),
  ChatModel(
    name: 'Kathmandu Nursery',
    lastMessage: 'Your plant is being prepared',
    time: '9:45 AM',
    isUnread: true,
  ),
  ChatModel(
    name: 'Green  Nursery',
    lastMessage: 'Thank you for your interest',
    time: '8:23 AM',
  ),
];

class ChatPage extends StatelessWidget {
  const new({super.key});

  //Draws one chat row
  Widget _chatTile(ChatModel chat) {
    return Card(
      color: Colors.white,
      margin: const .only(bottom: 12),
      child: ListTile(
        onTap: () {},
        leading: CircleAvatar(
          child: Text(chat.name[0]),
        ), //firs letter
        title: Text(chat.name, style: const TextStyle(fontWeight: .bold)),
        subtitle: Text('${chat.lastMessage} ${chat.time}'),
        trailing: chat.isUnread
            ? const Icon(Icons.circle, size: 12, color: AppColorsWidget.primary)
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatCubit(),
      child: SafeArea(
        child: BlocBuilder<ChatCubit, String>(
          builder: (context, query) {
            //Keep only the name that match the seatch
            final chats = dummyChats
                .where((chat) => chat.name.toLowerCase().contains(query))
                .toList();

            return ListView(
              padding: .all(16),
              children: [
                Center(
                  child: Text(
                    'Chats',
                    style: TextStyle(fontSize: 22, fontWeight: .bold),
                  ),
                ),
                const SizedBox(
                  height: 16,
                ),
                SearchBarWidget(onChanged: context.read<ChatCubit>().search),
                const SizedBox(
                  height: 16,
                ),
                const Text('Messages', style: TextStyle(fontWeight: .bold)),
                const SizedBox(
                  height: 12,
                ),
                if (chats.isEmpty)
                  const Center(
                    child: Text('No Data found'),
                  ),
                for (final chat in chats) _chatTile(chat),
              ],
            );
          },
        ),
      ),
    );
  }
}
