import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/presentation/blocs/auth_cubit.dart';
import '../../../auth/presentation/pages/login_screen.dart';
import '../../../chat/presentation/cubit/chat_cubit.dart';
import '../../../chat/presentation/widgets/calls_tab.dart';
import '../../../chat/presentation/widgets/chat_list_tab.dart';
import '../../../chat/presentation/widgets/contacts_tab.dart';
import '../../../chat/presentation/widgets/profile_tab.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  int _currentIndex = 0;
  List<String> titles = const ["Home", "Calls", "Contacts", "Settings"];
  List<Widget> pages = const [
    ChatListTab(),
    CallsTab(),
    ContactsTab(),
    ProfileTab(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initChatCubit();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final userId = context.read<AuthCubit>().state.user?.id;
    if (userId == null) return;

    final isOnline = state == AppLifecycleState.resumed;
    context.read<ChatCubit>().updateUserOnlineStatus(userId, isOnline);
  }

  void _initChatCubit() {
    final userId = context.read<AuthCubit>().state.user?.id;
    if (userId != null) {
      context.read<ChatCubit>().init(userId);
      context.read<ChatCubit>().updateUserOnlineStatus(userId, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.isUnAuthenticated) {
          _goToLoginPage(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SearchScreen()),
              );
            },
            icon: Icon(Icons.search, color: Colors.white),
          ),
          title: Text(
            titles[_currentIndex],
            style: TextStyle(color: Colors.white),
          ),
          centerTitle: true,
          actions: [IconButton(onPressed: () {}, icon: Icon(Icons.person))],
          backgroundColor: const Color(0xff00110C),
          actionsIconTheme: IconThemeData(color: Colors.white),
        ),
        body: SafeArea(child: pages[_currentIndex]),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (value) => setState(() => _currentIndex = value),
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.message),
              label: "Message",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "Calls"),
            BottomNavigationBarItem(
              icon: Icon(Icons.perm_contact_cal),
              label: "Contacts",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "Settings",
            ),
          ],
        ),
      ),
    );
  }

  void _goToLoginPage(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }
}
