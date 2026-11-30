import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/service_locator.dart';
import '../../../auth/data/models/user_model.dart';
import '../../../auth/presentation/blocs/auth_cubit.dart';
import '../../../chat/data/models/chat_room.dart';
import '../controllers/bloc/search_users_bloc.dart';
import '../../../chat/presentation/cubit/chat_cubit.dart';
import '../../../chat/presentation/pages/chat_room_screen.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SearchUsersBloc>(
      create: (context) => sl(),
      child: BlocListener<ChatCubit, ChatState>(
        listenWhen: (previous, current) =>
            previous.chatRoom != current.chatRoom,
        listener: (context, state) {
          if (state.chatRoom != null) {
            final currentUser = context.read<AuthCubit>().state.user;
            if (currentUser == null) return;
            if (!state.chatRoom!.participantIds.contains(currentUser.id)) {
              return;
            }

            final targetUserId = state.chatRoom!.participantIds.firstWhere(
              (id) => id != currentUser.id,
              orElse: () => '',
            );
            final targetUser = state.chatRoom!.participants[targetUserId];
            if (targetUser == null) return;

            _goToChatRoom(
              context,
              room: state.chatRoom!,
              targetUser: targetUser,
              currentUser: currentUser,
            );
          }
        },
        child: Scaffold(appBar: _buildAppBar(), body: _buildBody()),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('Search'),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Builder(
            builder: (context) {
              final searchUsersBloc = context.read<SearchUsersBloc>();
              return TextField(
                decoration: InputDecoration(
                  hintText: 'Search users...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Theme.of(context).cardColor,
                ),
                onChanged: (value) {
                  searchUsersBloc.add(SearchUsersEvent(query: value));
                },
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    return BlocBuilder<SearchUsersBloc, SearchUsersState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        final usersList = state.users;

        if (usersList == null || usersList.isEmpty) {
          return const Center(child: Text('No Users Found'));
        }

        return ListView.builder(
          itemCount: usersList.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(usersList[index].fullname),
              subtitle: Text(usersList[index].email),
              onLongPress: () {
                final chatCubit = context.read<ChatCubit>();
                final currentUser = context.read<AuthCubit>().state.user!;
                chatCubit.createChat(
                  targetUser: usersList[index],
                  currentUser: currentUser,
                );
              },
            );
          },
        );
      },
    );
  }

  void _goToChatRoom(
    BuildContext context, {
    required ChatRoom room,
    required User targetUser,
    required User currentUser,
  }) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => ChatRoomScreen(
          room: room,
          otherParticipant: targetUser,
          currentUser: currentUser,
        ),
      ),
    );
  }
}
