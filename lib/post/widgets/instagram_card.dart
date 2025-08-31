import 'package:flutter/material.dart';
import 'dots_indicator.dart';

import 'post_user_details.dart';
import 'actions_widget.dart';

class InstagramCard extends StatelessWidget {
  const InstagramCard({super.key});

  @override
  Widget build(BuildContext context) {
    // Get current date
    final now = DateTime.now();
    final day = now.day;
    final monthNames = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    final monthName = monthNames[now.month - 1];
    final dateString = '$day $monthName';
    
    return Column(
      children: [
        PostUserDetails(),
        Image.asset(
          'assets/images/your_image.jpg', // Replace with your actual image filename
          height: 400,
          fit: BoxFit.cover,
        ),
        SizedBox(height: 8),
        DotsIndicator(
          count: 3,
          activeIndex: 0,
        ),
        SizedBox(height: 4),
        ActionsWidget(),
        SizedBox(height: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SizedBox(width: 12),
                Text(
                  'according_tips',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 4),
                Row(
                  children: [
                    Container(
                      constraints: BoxConstraints(maxWidth: 240),
                      child: Text(
                        'Beatiful vs code! fhjdkdqfhjklhjfdqhjdfqhskkhjfdqsjkhlfdkshjqkhjqfdskhjfdqskljhqfdsklhjfdkhl ',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    Text('more', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ],
            ),
            SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.only(left: 12),
              child: Text(
                dateString,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
