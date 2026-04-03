import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class QuickActionSection extends StatelessWidget {
  const QuickActionSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: AppColors.background,
      child: Wrap(
        spacing: 20,
        runSpacing: 20,
        alignment: WrapAlignment.spaceEvenly,
        children: [
          _buildActionItem(
            context, 
            FontAwesomeIcons.heartbeat.asIconData, 
            'AI健康助手',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.users.asIconData, 
            '宠聚活动',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.mapMarker.asIconData, 
            '附近宠友',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.paw.asIconData, 
            '寻宠领养',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.graduationCap.asIconData, 
            '宠训课堂',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.book.asIconData, 
            '养宠百科',
          ),
          _buildActionItem(
            context, 
            FontAwesomeIcons.coins.asIconData, 
            '积分商城',
          ),
        ],
      ),
    );
  }

  Widget _buildActionItem(BuildContext context, IconData icon, String title) {
    return _ActionItemWidget(icon: icon, title: title);
  }
}

class _ActionItemWidget extends StatefulWidget {
  final IconData icon;
  final String title;

  const _ActionItemWidget({required this.icon, required this.title});

  @override
  __ActionItemWidgetState createState() => __ActionItemWidgetState();
}

class __ActionItemWidgetState extends State<_ActionItemWidget> {
  bool _isPressed = false;

  void _handleTap(BuildContext context) {
    switch (widget.title) {
      case 'AI健康助手':
        Navigator.pushNamed(context, '/ai/health');
        break;
      case '宠聚活动':
        Navigator.pushNamed(context, '/activity/list');
        break;
      case '附近宠友':
        Navigator.pushNamed(context, '/nearby/friends');
        break;
      case '寻宠领养':
        Navigator.pushNamed(context, '/lost/adopt/home');
        break;
      case '宠训课堂':
        Navigator.pushNamed(context, '/training/class');
        break;
      case '养宠百科':
        Navigator.pushNamed(context, '/encyclopedia');
        break;
      case '积分商城':
        Navigator.pushNamed(context, '/points/mall');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _handleTap(context);
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.identity()..scale(_isPressed ? 0.95 : 1.0),
        child: SizedBox(
          width: 80,
          child: Column(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primaryLight, AppColors.primary],
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.shadow,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Icon(
                  widget.icon,
                  color: Colors.white,
                  size: 30,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
