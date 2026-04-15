import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../screens/chat_screen.dart';
import '../screens/status_screen.dart';
import '../screens/call_screen.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('WhatsApp Clone'),
          bottom: TabBar(
            labelColor: AppConstants.primaryColor,
            unselectedLabelColor: AppConstants.textLight,
            indicatorColor: AppConstants.primaryColor,
            labelStyle: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 12,
            ),
            indicator: BoxDecoration(
              color: AppConstants.primaryColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
            ),
            indicatorSize: TabBarIndicatorSize.label,
            indicatorPadding: const EdgeInsets.symmetric(horizontal: 8),
            tabs: const [
              Tab(
                icon: Icon(Icons.chat_bubble_outline),
                text: 'Chat',
              ),
              Tab(
                icon: Icon(Icons.update),
                text: 'Status',
              ),
              Tab(
                icon: Icon(Icons.call_outlined),
                text: 'Panggilan',
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            ChatScreen(),
            StatusScreen(),
            CallScreen(),
          ],
        ),
      ),
    );
  }
}

// Contoh TabBar yang diletakkan di bawah (Bottom TabBar)
class BottomTabBar extends StatelessWidget {
  const BottomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tab di Bawah'),
        ),
        body: const TabBarView(
          children: [
            ChatScreen(),
            StatusScreen(),
            CallScreen(),
          ],
        ),
        bottomNavigationBar: Container(
          color: AppConstants.surfaceColor,
          child: const TabBar(
            labelColor: AppConstants.primaryColor,
            unselectedLabelColor: AppConstants.textLight,
            indicatorColor: AppConstants.primaryColor,
            tabs: [
              Tab(icon: Icon(Icons.chat_bubble_outline), text: 'Chat'),
              Tab(icon: Icon(Icons.update), text: 'Status'),
              Tab(icon: Icon(Icons.call_outlined), text: 'Panggilan'),
            ],
          ),
        ),
      ),
    );
  }
}