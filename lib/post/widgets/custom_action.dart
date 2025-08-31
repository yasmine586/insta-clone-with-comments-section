import 'package:flutter/material.dart';

class CustomAction extends StatefulWidget {
  final IconData icon;
  const CustomAction({super.key, required this.icon});

  @override
  State<CustomAction> createState() => _CustomActionState();
}

class _CustomActionState extends State<CustomAction>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _showCommentSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.75,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              margin: EdgeInsets.only(top: 8),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[600],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            // Header
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Comments',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(Icons.close, color: Colors.white, size: 24),
                  ),
                ],
              ),
            ),
            Divider(color: Colors.grey[800]),
            // Comments list
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildComment('john_doe', 'Amazing post! 🔥', '2h'),
                  _buildComment('flutter_dev', 'Beautiful code indeed!', '1h'),
                  _buildComment('coding_life', 'Love the VS Code setup!', '45m'),
                  _buildComment('tech_guru', 'What theme are you using?', '30m'),
                  _buildComment('dev_community', 'Great workspace organization!', '15m'),
                  _buildComment('code_master', 'Inspiring setup! 💻', '10m'),
                  _buildComment('programmer_life', 'Clean and minimal, love it!', '5m'),
                ],
              ),
            ),
            // Comment input
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[850],
                border: Border(
                  top: BorderSide(color: Colors.grey[800]!, width: 0.5),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 16,
                    backgroundImage: AssetImage('assets/images/your_image2.jpg'),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.grey[800],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'Add a comment...',
                        style: TextStyle(color: Colors.grey[400]),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Post',
                    style: TextStyle(
                      color: Colors.blue[400],
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComment(String username, String comment, String time) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.grey[700],
            child: Text(
              username[0].toUpperCase(),
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: TextStyle(color: Colors.white),
                    children: [
                      TextSpan(
                        text: username,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      TextSpan(text: ' $comment'),
                    ],
                  ),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'Reply',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'Like',
                      style: TextStyle(color: Colors.grey[500], fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _handleTap() {
    if (widget.icon == Icons.comment_outlined) {
      setState(() {
        _isPressed = true;
      });
      
      _animationController.forward().then((_) {
        _animationController.reverse().then((_) {
          setState(() {
            _isPressed = false;
          });
          _showCommentSheet(context);
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTapDown: (_) {
          if (widget.icon == Icons.comment_outlined) {
            setState(() {
              _isPressed = true;
            });
            _animationController.forward();
          }
        },
        onTapUp: (_) {
          if (widget.icon == Icons.comment_outlined) {
            _animationController.reverse().then((_) {
              setState(() {
                _isPressed = false;
              });
              _showCommentSheet(context);
            });
          }
        },
        onTapCancel: () {
          if (widget.icon == Icons.comment_outlined) {
            setState(() {
              _isPressed = false;
            });
            _animationController.reverse();
          }
        },
        child: AnimatedBuilder(
          animation: _scaleAnimation,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: _isPressed && widget.icon == Icons.comment_outlined
                      ? Colors.grey[800]?.withOpacity(0.3)
                      : Colors.transparent,
                ),
                child: Row(
                  children: [
                    Icon(
                      widget.icon,
                      size: 28,
                      color: _isPressed && widget.icon == Icons.comment_outlined
                          ? Colors.blue[400]
                          : Colors.white,
                    ),
                    SizedBox(width: 4),
                    Text(
                      '1,024',
                      style: TextStyle(
                        color: _isPressed && widget.icon == Icons.comment_outlined
                            ? Colors.blue[400]
                            : Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
