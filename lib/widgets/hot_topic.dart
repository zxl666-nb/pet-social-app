import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/screens/common/topic_detail_screen.dart';

class HotTopicSection extends StatelessWidget {
  const HotTopicSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(vertical: 8),
      color: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '铲屎官热议',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  // 跳转到话题列表页面
                  Navigator.pushNamed(context, '/topic/list');
                },
                child: Row(
                  children: [
                    Text(
                      '更多',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(FontAwesomeIcons.angleRight.asIconData, size: 14, color: AppColors.textSecondary),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 120,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (int i = 0; i < 3; i++)
                  Container(
                    width: (MediaQuery.of(context).size.width - 96) / 3,
                    child: _buildTopicCard(context, i),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicCard(BuildContext context, int index) {
    final topics = [
      {
        'title': '如何让猫咪爱上喝水？',
        'participants': '128人参与',
        'content': '猫咪不爱喝水怎么办？试试这些方法，让你的猫咪爱上喝水...',
        'likes': 45,
      },
      {
        'title': '狗狗挑食怎么办？',
        'participants': '96人参与',
        'content': '狗狗挑食是常见问题，试试这些方法，让你的狗狗爱上吃饭...',
        'likes': 32,
      },
      {
        'title': '宠物疫苗全攻略',
        'participants': '156人参与',
        'content': '宠物疫苗接种时间表，新手宠主必看，让你的宠物健康成长...',
        'likes': 68,
      },
    ];

    final topic = topics[index];

    return _TopicCardWidget(topic: topic);
  }
}

class _TopicCardWidget extends StatefulWidget {
  final Map<String, dynamic> topic;

  const _TopicCardWidget({required this.topic});

  @override
  __TopicCardWidgetState createState() => __TopicCardWidgetState();
}

class __TopicCardWidgetState extends State<_TopicCardWidget> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        // 跳转到话题详情页面
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TopicDetailScreen(topicTitle: widget.topic['title'] as String),
          ),
        );
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        transform: Matrix4.identity()..scale(_isPressed ? 0.98 : 1.0),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: 6,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.topic['title'] as String,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Container(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.users.asIconData, size: 9, color: AppColors.textTertiary),
                        const SizedBox(width: 2),
                        Text(
                          widget.topic['participants'] as String,
                          style: TextStyle(
                            fontSize: 8,
                            color: AppColors.textTertiary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(FontAwesomeIcons.heart.asIconData, size: 9, color: AppColors.textTertiary),
                        const SizedBox(width: 2),
                        Text(
                          '${widget.topic['likes']}',
                          style: TextStyle(
                            fontSize: 8,
                            color: AppColors.textTertiary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}