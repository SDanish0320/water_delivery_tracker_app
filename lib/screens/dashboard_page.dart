import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/stat_card.dart';

class DashboardPage extends StatelessWidget {
  final Random _random = Random();
  

  final List<Color> cardColors = [
    const Color(0xFF6C5CE7), 
    const Color(0xFF00B894), 
    const Color(0xFFFD79A8), 
    const Color(0xFFFDCB6E), 
  ];

  int _randomCount(int max, [int min = 0]) {
    return min + _random.nextInt(max);
  }

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        "title": "Total Customers",
        "count": _randomCount(120, 50),
        "icon": Icons.people_alt_rounded,
      },
      {
        "title": "Bottles Delivered",
        "count": _randomCount(500, 100),
        "icon": Icons.local_drink_rounded,
      },
      {
        "title": "Pending Invoices",
        "count": _randomCount(30, 5),
        "icon": Icons.receipt_long_rounded,
      },
      {
        "title": "Monthly Revenue",
        "count": _randomCount(120000, 50000),
        "icon": Icons.attach_money_rounded,
      },
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
       //statistics
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1.0,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            itemCount: stats.length,
            itemBuilder: (context, index) {
              final stat = stats[index];
              return StatCard(
                icon: stat["icon"] as IconData,
                title: stat["title"] as String,
                count: stat["count"] as int,
                cardColor: cardColors[index],
              );
            },
          ),
          

          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                )
              ],
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            cardColors[0].withOpacity(0.2),
                            cardColors[0].withOpacity(0.1),
                          ],
                        ),
                      ),
                      child: Icon(Icons.notifications_rounded, 
                          color: cardColors[0], size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      "Recent Activities",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).textTheme.titleLarge?.color,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        "View All",
                        style: TextStyle(color: cardColors[0]),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildActivityItem(
                  "New order from customer #1234", 
                  "10 min ago",
                  cardColors[0],
                ),
                _buildActivityItem(
                  "Payment received for invoice #456", 
                  "1 hour ago",
                  cardColors[1],
                ),
                _buildActivityItem(
                  "Delivery completed for order #789", 
                  "3 hours ago",
                  cardColors[2],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}