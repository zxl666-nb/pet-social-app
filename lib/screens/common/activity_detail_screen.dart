import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/services/firebase_service.dart';

class ActivityDetailScreen extends StatefulWidget {
  final String activityId;

  const ActivityDetailScreen({super.key, required this.activityId});

  @override
  _ActivityDetailScreenState createState() => _ActivityDetailScreenState();
}

class _ActivityDetailScreenState extends State<ActivityDetailScreen> {
  final TextEditingController _commentController = TextEditingController();
  List<Comment> _comments = [];

  @override
  void initState() {
    super.initState();
    _loadComments();
  }

  Future<void> _loadComments() async {
    try {
      final querySnapshot = await FirebaseService.firestore
          .collection('activities')
          .doc(widget.activityId)
          .collection('comments')
          .orderBy('time', descending: true)
          .get();
      
      setState(() {
        _comments = querySnapshot.docs.map((doc) {
          final data = doc.data();
          return Comment(
            userName: data['userName'],
            content: data['content'],
            time: data['time'],
            avatar: data['avatar'],
          );
        }).toList();
      });
    } catch (e) {
      print('Error loading comments: $e');
    }
  }

  Future<void> _sendComment() async {
    String content = _commentController.text.trim();
    if (content.isNotEmpty) {
      Comment newComment = Comment(
        userName: '我',
        content: content,
        time: DateTime.now().toString().substring(0, 10),
        avatar: 'https://picsum.photos/200/200?random=1',
      );
      
      try {
        await FirebaseService.firestore
            .collection('activities')
            .doc(widget.activityId)
            .collection('comments')
            .add({
          'userName': newComment.userName,
          'content': newComment.content,
          'time': newComment.time,
          'avatar': newComment.avatar,
        });
        
        setState(() {
          _comments.insert(0, newComment);
          _commentController.clear();
        });
        
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('评论发送成功！')),
        );
      } catch (e) {
        print('Error sending comment: $e');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('评论发送失败，请重试！')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SafeArea(
        child: Column(
          children: [
            // 顶部标题栏
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Center(
                      child: Text('活动详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.share),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            // 活动内容
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // 活动封面图
                    Container(
                      width: double.infinity,
                      height: 200,
                      child: Image.network(
                        'https://trae-api-cn.mchost.guru/api/ide/v1/text_to_image?prompt=pet%20sports%20event&image_size=landscape_16_9',
                        fit: BoxFit.cover,
                      ),
                    ),
                    // 活动信息
                    Container(
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('宠物运动会', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              Icon(FontAwesomeIcons.calendar.asIconData, size: 16, color: Colors.grey),
                              SizedBox(width: 8),
                              Text('2026-04-01 14:00', style: TextStyle(fontSize: 14)),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(FontAwesomeIcons.mapMarker.asIconData, size: 16, color: Colors.grey),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text('北京市朝阳区朝阳公园', style: TextStyle(fontSize: 14)),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(FontAwesomeIcons.userGroup.asIconData, size: 16, color: Colors.grey),
                              SizedBox(width: 8),
                              Text('已报名: 56/100', style: TextStyle(fontSize: 14)),
                            ],
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Icon(FontAwesomeIcons.tag.asIconData, size: 16, color: Colors.grey),
                              SizedBox(width: 8),
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Color(0xFFF5F5F5),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text('宠物比赛', style: TextStyle(fontSize: 12)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // 活动详情
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('活动详情', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 16),
                          Text('欢迎参加我们的宠物运动会！这是一场专为宠物和主人准备的盛会，包含多种有趣的比赛项目和互动环节。', style: TextStyle(fontSize: 14, height: 1.5)),
                          SizedBox(height: 12),
                          Text('活动流程：', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text('1. 13:30-14:00 签到入场', style: TextStyle(fontSize: 14)),
                          Text('2. 14:00-14:30 开幕式', style: TextStyle(fontSize: 14)),
                          Text('3. 14:30-16:00 比赛环节', style: TextStyle(fontSize: 14)),
                          Text('4. 16:00-16:30 颁奖仪式', style: TextStyle(fontSize: 14)),
                          Text('5. 16:30-17:00 自由交流', style: TextStyle(fontSize: 14)),
                          SizedBox(height: 12),
                          Text('比赛项目：', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text('• 狗狗赛跑', style: TextStyle(fontSize: 14)),
                          Text('• 猫咪敏捷赛', style: TextStyle(fontSize: 14)),
                          Text('• 宠物才艺展示', style: TextStyle(fontSize: 14)),
                          Text('• 主人宠物默契赛', style: TextStyle(fontSize: 14)),
                          SizedBox(height: 12),
                          Text('注意事项：', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text('1. 请携带宠物的疫苗证明', style: TextStyle(fontSize: 14)),
                          Text('2. 请为宠物准备好牵引绳和便袋', style: TextStyle(fontSize: 14)),
                          Text('3. 请遵守现场工作人员的指引', style: TextStyle(fontSize: 14)),
                          Text('4. 如有任何问题，请及时联系工作人员', style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    // 发起人信息
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('发起人信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 16),
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 30,
                                backgroundImage: NetworkImage('https://picsum.photos/200/200?random=100'),
                              ),
                              SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('宠物爱好者协会', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    SizedBox(height: 4),
                                    Text('已发起 23 场活动', style: TextStyle(fontSize: 14, color: Colors.grey)),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () {},
                                child: Text('关注', style: TextStyle(fontSize: 14, color: Colors.blue)),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // 评论区
                    Container(
                      margin: EdgeInsets.only(top: 10),
                      padding: EdgeInsets.all(20),
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('评论', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          SizedBox(height: 16),
                          // 评论输入框
                          Container(
                            height: 40,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey.shade200),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                SizedBox(width: 12),
                                Expanded(
                                  child: TextField(
                                    controller: _commentController,
                                    decoration: InputDecoration(
                                      hintText: '写下你的评论...',
                                      border: InputBorder.none,
                                      hintStyle: TextStyle(fontSize: 14, color: Colors.grey),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.send, color: Colors.blue),
                                  onPressed: _sendComment,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 16),
                          // 评论列表
                          _comments.isEmpty
                              ? Container(
                                  padding: EdgeInsets.symmetric(vertical: 40),
                                  child: Text('暂无评论，快来发表你的看法吧！', style: TextStyle(color: Colors.grey)),
                                )
                              : Column(
                                  children: _comments.map((comment) {
                                    return _buildCommentItem(
                                      comment.userName,
                                      comment.content,
                                      comment.time,
                                      comment.avatar,
                                    );
                                  }).toList(),
                                ),
                        ],
                      ),
                    ),
                    SizedBox(height: 100), // 为底部导航栏留出空间
                  ],
                ),
              ),
            ),
            // 底部操作栏
            Container(
              height: 56,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(FontAwesomeIcons.heart.asIconData, color: Colors.red),
                    onPressed: () {},
                  ),
                  SizedBox(width: 16),
                  IconButton(
                    icon: Icon(FontAwesomeIcons.comment.asIconData),
                    onPressed: () {},
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        // 报名参加活动
                        _showSignUpDialog();
                      },
                      child: Text('立即报名', style: TextStyle(fontSize: 16)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFF6B81),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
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

  Widget _buildCommentItem(String userName, String content, String time, String avatar) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(avatar),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(userName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    Text(time, style: TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                SizedBox(height: 8),
                Text(content, style: TextStyle(fontSize: 14)),
                SizedBox(height: 8),
                Row(
                  children: [
                    TextButton(
                      onPressed: () {},
                      child: Text('回复', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Text('点赞', style: TextStyle(fontSize: 12, color: Colors.grey)),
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

  void _showSignUpDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('确认报名'),
          content: Text('确定要报名参加宠物运动会吗？'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('取消'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('报名成功！')),
                );
              },
              child: Text('确定', style: TextStyle(color: Color(0xFFFF6B81))),
            ),
          ],
        );
      },
    );
  }
}

class Comment {
  String userName;
  String content;
  String time;
  String avatar;

  Comment({
    required this.userName,
    required this.content,
    required this.time,
    required this.avatar,
  });
}
