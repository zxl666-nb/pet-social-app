import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';

class TopicDetailScreen extends StatefulWidget {
  final String topicTitle;

  const TopicDetailScreen({Key? key, required this.topicTitle}) : super(key: key);

  @override
  _TopicDetailScreenState createState() => _TopicDetailScreenState();
}

class _TopicDetailScreenState extends State<TopicDetailScreen> {
  TextEditingController _commentController = TextEditingController();
  bool _hasVoted = false;
  int _voteCount = 128;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // 顶部标题栏
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Icon(FontAwesomeIcons.arrowLeft.asIconData, size: 24, color: Color(0xFF666666)),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(widget.topicTitle, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // 弹出分享弹窗
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            content: Container(
                              width: 200,
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text('分享到', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                                  const SizedBox(height: 16),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                                    children: [
                                      _buildShareOption(FontAwesomeIcons.weixin.asIconData, '微信'),
                                      _buildShareOption(FontAwesomeIcons.qq.asIconData, 'QQ'),
                                      _buildShareOption(FontAwesomeIcons.copy.asIconData, '复制链接'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                      child: Icon(FontAwesomeIcons.share.asIconData, size: 24, color: Color(0xFF666666)),
                    ),
                  ],
                ),
              ),
              
              // 话题信息区
              Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 封面图
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: NetworkImage('https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20allergy%20prevention&image_size=landscape_16_9'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    
                    // 话题信息
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.topicTitle, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                          const SizedBox(height: 8),
                          Text('春季是宠物过敏的高发季节，本文分享一些预防宠物过敏的方法和建议，帮助宠主们更好地照顾自己的爱宠。', style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(FontAwesomeIcons.users.asIconData, size: 12, color: Color(0xFF999999)),
                              const SizedBox(width: 4),
                              Text('1280人参与', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                              const SizedBox(width: 16),
                              Icon(FontAwesomeIcons.comment.asIconData, size: 12, color: Color(0xFF999999)),
                              const SizedBox(width: 4),
                              Text('326条热议', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('健康', style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // 互动区
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  children: [
                    // 投票按钮
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (!_hasVoted) {
                            _voteCount++;
                            _hasVoted = true;
                          }
                        });
                      },
                      child: Container(
                        height: 40,
                        decoration: BoxDecoration(
                          color: _hasVoted ? Color(0xFFF5F5F5) : Color(0xFFFF6B81),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(FontAwesomeIcons.thumbsUp.asIconData, size: 16, color: _hasVoted ? Color(0xFF999999) : Colors.white),
                              const SizedBox(width: 8),
                              Text('支持这个话题', style: TextStyle(fontSize: 14, color: _hasVoted ? Color(0xFF999999) : Colors.white)),
                              const SizedBox(width: 8),
                              Text('$_voteCount', style: TextStyle(fontSize: 14, color: _hasVoted ? Color(0xFF999999) : Colors.white)),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    
                    // 评论输入框
                    Container(
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(color: Color(0xFFF0F0F0)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: TextField(
                                controller: _commentController,
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: '写下你的评论...',
                                  hintStyle: TextStyle(color: Color(0xFF999999), fontSize: 14),
                                ),
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              if (_commentController.text.isNotEmpty) {
                                // 发布评论
                                _commentController.clear();
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: Color(0xFFFF6B81),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Text('发送', style: TextStyle(fontSize: 14, color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              // 评论列表
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('评论 (326)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    const SizedBox(height: 16),
                    _buildCommentItem('https://picsum.photos/200/200?random=10', '宠物爱好者', '春季确实是宠物过敏的高发季节，我家狗狗每年这个时候都会打喷嚏，请问有什么好的预防方法吗？', '2小时前', 45),
                    const SizedBox(height: 16),
                    _buildCommentItem('https://picsum.photos/200/200?random=11', '猫咪控', '我家猫咪对花粉过敏，一到春天就会不停地抓耳朵，看了很心疼。', '5小时前', 28),
                    const SizedBox(height: 16),
                    _buildCommentItem('https://picsum.photos/200/200?random=12', '宠物医生', '建议定期给宠物梳理毛发，减少过敏原的积累，同时保持室内空气流通，可以使用空气净化器。', '1天前', 89),
                  ],
                ),
              ),
              
              // 相关动态区
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                padding: const EdgeInsets.all(16),
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('相关动态', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    const SizedBox(height: 16),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildRelatedDynamic('https://picsum.photos/400/300?random=20', '宠物爱好者', '今天带狗狗去公园玩，它玩得可开心了！#春季宠物过敏预防', '128', '32'),
                          const SizedBox(width: 12),
                          _buildRelatedDynamic('https://picsum.photos/400/300?random=21', '猫咪控', '我家猫咪今天又调皮了，把我的杯子打翻了！#春季宠物过敏预防', '89', '15'),
                          const SizedBox(width: 12),
                          _buildRelatedDynamic('https://picsum.photos/400/300?random=22', '宠物医生', '今天接诊了几只因为过敏来就诊的宠物，春季宠物过敏真的需要重视！', '156', '45'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 100), // 为底部导航栏留出空间
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShareOption(IconData icon, String label) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Color(0xFFF5F5F5),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Icon(icon, size: 24, color: Color(0xFF666666)),
        ),
        const SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
      ],
    );
  }

  Widget _buildCommentItem(String avatarUrl, String userName, String content, String time, int likeCount) {
    return Container(
      height: 80,
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(avatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(userName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    Text(time, style: TextStyle(fontSize: 10, color: Color(0xFF999999))),
                  ],
                ),
                Text(content, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // 点赞评论
                      },
                      child: Row(
                        children: [
                          Icon(FontAwesomeIcons.heart.asIconData, size: 12, color: Color(0xFF999999)),
                          const SizedBox(width: 4),
                          Text('$likeCount', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        // 回复评论
                      },
                      child: Text('回复', style: TextStyle(fontSize: 12, color: Color(0xFF999999))),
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

  Widget _buildRelatedDynamic(String imageUrl, String userName, String content, String likeCount, String commentCount) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/dynamic/detail');
      },
      child: Container(
        width: 200,
        height: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 2,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 200,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                image: DecorationImage(
                  image: NetworkImage(imageUrl),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(userName, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                  const SizedBox(height: 4),
                  Text(content, style: TextStyle(fontSize: 12, color: Color(0xFF666666)), maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(FontAwesomeIcons.heart.asIconData, size: 10, color: Color(0xFF999999)),
                      const SizedBox(width: 4),
                      Text(likeCount, style: TextStyle(fontSize: 10, color: Color(0xFF999999))),
                      const SizedBox(width: 12),
                      Icon(FontAwesomeIcons.comment.asIconData, size: 10, color: Color(0xFF999999)),
                      const SizedBox(width: 4),
                      Text(commentCount, style: TextStyle(fontSize: 10, color: Color(0xFF999999))),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
