import 'package:flutter/material.dart';
import '../utils/constants.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        itemCount: 8,
        itemBuilder: (context, index) {
          final isIncoming = index % 2 == 0;
          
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
                  backgroundColor: isIncoming 
                      ? AppConstants.successColor.withValues(alpha: 0.2)
                      : AppConstants.errorColor.withValues(alpha: 0.2),
                  child: Icon(
                    isIncoming ? Icons.call_received : Icons.call_made,
                    color: isIncoming ? AppConstants.successColor : AppConstants.errorColor,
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
                      Row(
                        children: [
                          Icon(
                            isIncoming ? Icons.arrow_downward : Icons.arrow_upward,
                            size: 12,
                            color: isIncoming ? AppConstants.successColor : AppConstants.errorColor,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isIncoming ? 'Panggilan masuk' : 'Panggilan keluar',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppConstants.textMedium,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.call, color: AppConstants.primaryColor),
                  onPressed: () {},
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppConstants.successColor,
        child: const Icon(Icons.add_call),
      ),
    );
  }
}