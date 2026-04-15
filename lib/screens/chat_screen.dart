import 'package:flutter/material.dart';
import '../utils/constants.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: AppConstants.smallPadding),
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: AppConstants.surfaceColor,
              borderRadius: BorderRadius.circular(AppConstants.defaultRadius),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppConstants.primaryColor.withValues(alpha: 0.2),
                  child: Text(
                    '${index + 1}',
                    style: TextStyle(color: AppConstants.primaryColor),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kontak ${index + 1}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppConstants.textDark,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pesan terakhir dari kontak...',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppConstants.textMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${index + 1}:${index * 2}',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppConstants.textLight,
                  ),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppConstants.primaryColor,
        child: const Icon(Icons.chat_bubble_outline),
      ),
    );
  }
}