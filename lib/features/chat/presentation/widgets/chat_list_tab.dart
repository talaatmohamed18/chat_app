import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/blocs/auth_cubit.dart';
import '../cubit/chat_cubit.dart';
import 'chat_item.dart';

class ChatListTab extends StatelessWidget {
  const ChatListTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ChatCubit, ChatState>(
        builder: (context, state) {
          if (state.isInitial || state.isLoading && state.chatRooms.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.isError && state.chatRooms.isEmpty) {
            return Center(child: Text(state.error ?? 'Something went wrong'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              final userId = context.read<AuthCubit>().state.user?.id;
              if (userId != null) {
                context.read<ChatCubit>().init(userId);
              }
            },
            child: ListView.separated(
              itemCount: state.chatRooms.length + (state.hasMore ? 1 : 0),
              separatorBuilder: (context, index) => const Divider(),
              itemBuilder: (context, index) {
                if (index == state.chatRooms.length) {
                  if (state.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return const SizedBox();
                }

                final room = state.chatRooms[index];
                return ChatItem(room: room);
              },
            ),
          );
        },
      ),
    );
  }
}

// ListView(
//   children: [
//     Container(
//       color: Colors.black,
//       height: 110,
//       padding: EdgeInsets.all(18),
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         itemCount: 10,
//         itemBuilder: (context, index) {
//           return Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8.0),
//             child: Container(
//               width: 70,
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 border: Border.all(),
//                 borderRadius: BorderRadius.circular(40),
//               ),
//             ),
//           );
//         },
//       ),
//     ),

//     Container(
//       height: 600,
//       padding: EdgeInsets.all(18),
//       child: ListView.builder(
//         itemCount: 10,
//         itemBuilder: (context, index) {
//           return SizedBox(
//             height: 70,
//             child: ListTile(
//               leading: CircleAvatar(child: Text("${index + 1}")),
//               title: Text("Person ${index + 1}"),
//               trailing: CircleAvatar(child: Text("${index * 2}")),
//             ),
//           );
//         },
//       ),
//     ),
//     // Expanded(child: ChatMessages()),
//     // NewMessage(),
//   ],
// );
