import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:pet_social_app/utils/extensions.dart';
import 'package:pet_social_app/providers/dynamic_provider.dart';
import 'package:pet_social_app/services/firebase_service.dart';
import 'package:pet_social_app/screens/common/friend_home_screen.dart';
import 'package:pet_social_app/screens/common/ar_map_screen.dart';

class DynamicDetailScreen extends StatefulWidget {
  final dynamic dynamicData;

  const DynamicDetailScreen({super.key, this.dynamicData});

  // 添加一个工厂方法来从路由参数创建页面
  factory DynamicDetailScreen.fromRouteArguments(Map<String, dynamic> arguments) {
    return DynamicDetailScreen(dynamicData: arguments['dynamicData']);
  }

  @override
  _DynamicDetailScreenState createState() => _DynamicDetailScreenState();
}

class _DynamicDetailScreenState extends State<DynamicDetailScreen> {
  bool _isCollected = false;
  late dynamic _currentDynamicData;
  TextEditingController _commentController = TextEditingController();
  FocusNode _commentFocusNode = FocusNode();
  
  // 评论列表
  List<Map<String, dynamic>> _comments = [
    {
      'avatar': 'https://picsum.photos/200/200?random=11',
      'userName': '猫咪控',
      'content': '好可爱的狗狗！我家猫咪也很喜欢去公园玩。',
      'time': '1小时前',
      'likeCount': 25,
      'isLiked': false,
    },
    {
      'avatar': 'https://picsum.photos/200/200?random=12',
      'userName': '狗狗达人',
      'content': '金毛真的很适合户外活动，精力充沛！',
      'time': '2小时前',
      'likeCount': 18,
      'isLiked': false,
    },
    {
      'avatar': 'https://picsum.photos/200/200?random=13',
      'userName': '宠物爱好者2',
      'content': '请问这是哪个公园？看起来环境不错。',
      'time': '3小时前',
      'likeCount': 12,
      'isLiked': false,
    },
  ];

  @override
  void initState() {
    super.initState();
    // 初始化数据，如果没有传递参数，使用默认数据
    _currentDynamicData = widget.dynamicData ?? {
      'id': 'default_1',
      'avatar': 'https://picsum.photos/200/200?random=10',
      'username': '宠物爱好者',
      'time': '2小时前',
      'location': '北京朝阳公园',
      'content': '今天带狗狗去公园玩，它玩得可开心了！到处跑到处跳，还认识了很多新朋友。',
      'images': [
        'https://picsum.photos/400/300?random=20',
      ],
      'petType': '金毛',
      'petTypeColor': Colors.blue.shade100,
      'petTypeTextColor': Colors.blue.shade500,
      'likeCount': 128,
      'commentCount': 0,
      'isLiked': false,
      'isCollected': false,
    };
    _isCollected = _currentDynamicData['isCollected'] ?? false;
    
    // 加载评论数据
    if (_currentDynamicData['id'] != null) {
      _loadComments();
    }
  }
  
  @override
  void dispose() {
    _commentController.dispose();
    _commentFocusNode.dispose();
    super.dispose();
  }
  
  Future<void> _loadComments() async {
    try {
      if (_currentDynamicData['id'] != null) {
        final commentDocs = await FirebaseService.getComments(_currentDynamicData['id']);
        final comments = commentDocs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          data['id'] = doc.id;
          return data;
        }).toList();
        
        if (comments.isNotEmpty) {
          setState(() {
            _comments = comments;
          });
        }
      }
    } catch (e) {
      print('Load comments failed: $e');
    }
  }

  int get _commentCount => _comments.length;

  void _toggleLike(DynamicProvider dynamicProvider) {
    bool currentLiked = _currentDynamicData['isLiked'] ?? false;
    int currentLikeCount = _currentDynamicData['likeCount'] ?? 0;
    bool newLiked = !currentLiked;
    int newLikeCount = newLiked ? currentLikeCount + 1 : currentLikeCount - 1;
    
    // 更新本地状态
    setState(() {
      _currentDynamicData['isLiked'] = newLiked;
      _currentDynamicData['likeCount'] = newLikeCount;
    });
    
    // 显示点赞/取消点赞提示
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(newLiked ? '点赞成功' : '取消点赞'),
        duration: Duration(seconds: 1),
      ),
    );
    
    // 更新DynamicProvider中的数据
    if (_currentDynamicData['id'] != null) {
      dynamicProvider.updateDynamic(_currentDynamicData['id'], {
        'isLiked': newLiked,
        'likeCount': newLikeCount
      });
    }
  }

  void _toggleCollect() {
    setState(() {
      _isCollected = !_isCollected;
      // 显示收藏成功或取消收藏的提示
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isCollected ? '收藏成功' : '取消收藏'),
          duration: Duration(seconds: 1),
        ),
      );
      
      // 更新DynamicProvider中的收藏状态
      final dynamicProvider = Provider.of<DynamicProvider>(context, listen: false);
      if (_currentDynamicData['id'] != null) {
        dynamicProvider.updateDynamic(_currentDynamicData['id'], {
          'isCollected': _isCollected
        });
      }
    });
  }

  void _shareDynamic() {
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<DynamicProvider>(
        builder: (context, dynamicProvider, child) {
          // 从DynamicProvider中获取最新的动态数据
          if (_currentDynamicData['id'] != null) {
            final dynamic updatedDynamic = dynamicProvider.dynamics.firstWhere(
              (d) => d['id'] == _currentDynamicData['id'],
              orElse: () => _currentDynamicData
            );
            _currentDynamicData = updatedDynamic;
          }
          
          bool isLiked = _currentDynamicData['isLiked'] ?? false;
          int likeCount = _currentDynamicData['likeCount'] ?? 0;
          
          return SafeArea(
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
                          child: Text('动态详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                        ),
                      ),
                      GestureDetector(
                        onTap: _shareDynamic,
                        child: Icon(FontAwesomeIcons.share.asIconData, size: 24, color: Color(0xFF666666)),
                      ),
                    ],
                  ),
                ),
                // 内容区域
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 发布者信息区
                        Container(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  // 跳转到宠友主页
                                  Navigator.pushNamed(context, '/friend/home');
                                },
                                child: CircleAvatar(
                                  backgroundImage: NetworkImage(_currentDynamicData['avatar'] ?? 'https://picsum.photos/200/200?random=default'),
                                  radius: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        // 跳转到宠友主页
                                        Navigator.pushNamed(context, '/friend/home');
                                      },
                                      child: Text(_currentDynamicData['username'] ?? '匿名用户', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: Text('宠主等级 Lv.5', style: TextStyle(fontSize: 12, color: Color(0xFF666666))),
                                        ),
                                        const SizedBox(width: 12),
                                        Text(_currentDynamicData['time'] ?? '未知时间', style: const TextStyle(fontSize: 12, color: Color(0xFF999999))),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    if (_currentDynamicData['location'] != null)
                                      GestureDetector(
                                        onTap: () {
                                          // 跳转到AR遛宠地图页
                                          Navigator.pushNamed(context, '/ar/map');
                                        },
                                        child: Row(
                                          children: [
                                            Icon(FontAwesomeIcons.mapMarker.asIconData, size: 12, color: Color(0xFF999999)),
                                            const SizedBox(width: 4),
                                            Text(_currentDynamicData['location'], style: const TextStyle(fontSize: 12, color: Color(0xFF999999))),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // 动态内容区
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text(_currentDynamicData['content'] ?? '', style: const TextStyle(fontSize: 16, color: Color(0xFF333333))),
                        ),

                        // 宠物标签
                        if (_currentDynamicData['petType'] != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: _currentDynamicData['petTypeColor'] ?? Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                _currentDynamicData['petType'],
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _currentDynamicData['petTypeTextColor'] ?? Colors.blue.shade500,
                                ),
                              ),
                            ),
                          ),

                        // 图片/视频区
                        if (_currentDynamicData['images'] != null && (_currentDynamicData['images'] as List).isNotEmpty)
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            child: GestureDetector(
                              onTap: () {
                                // 图片预览
                              },
                              child: Image.network(
                                _currentDynamicData['images'][0] ?? 'https://picsum.photos/400/300?random=default',
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                        // 互动栏
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                          decoration: const BoxDecoration(
                            border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              GestureDetector(
                                onTap: () => _toggleLike(dynamicProvider),
                                child: Row(
                                  children: [
                                    Icon(
                                      isLiked ? FontAwesomeIcons.solidHeart.asIconData : FontAwesomeIcons.heart.asIconData,
                                      size: 18,
                                      color: isLiked ? const Color(0xFFFF3B30) : const Color(0xFF666666),
                                    ),
                                    const SizedBox(width: 6),
                                    Text('$likeCount', style: const TextStyle(color: Color(0xFF666666))),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // 聚焦评论输入框
                                  FocusScope.of(context).requestFocus(_commentFocusNode);
                                },
                                child: Row(
                                  children: [
                                    Icon(FontAwesomeIcons.comment.asIconData, size: 18, color: Color(0xFF666666)),
                                    const SizedBox(width: 6),
                                    Text('$_commentCount', style: const TextStyle(color: Color(0xFF666666))),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: _toggleCollect,
                                child: Row(
                                  children: [
                                    Icon(
                                      _isCollected ? FontAwesomeIcons.solidStar.asIconData : FontAwesomeIcons.star.asIconData,
                                      size: 18,
                                      color: _isCollected ? const Color(0xFFFF9500) : const Color(0xFF666666),
                                    ),
                                    const SizedBox(width: 6),
                                    const Text('收藏', style: TextStyle(color: Color(0xFF666666))),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: _shareDynamic,
                                child: Row(
                                  children: [
                                    Icon(FontAwesomeIcons.shareAlt.asIconData, size: 18, color: Color(0xFF666666)),
                                    const SizedBox(width: 6),
                                    const Text('分享', style: TextStyle(color: Color(0xFF666666))),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        // 评论区
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(16),
                          color: Colors.white,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('评论 ($_commentCount)', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                              const SizedBox(height: 16),
                              if (_comments.isEmpty)
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(32),
                                    child: Column(
                                      children: [
                                        Icon(FontAwesomeIcons.commentDots.asIconData, size: 48, color: Color(0xFFCCCCCC)),
                                        SizedBox(height: 16),
                                        Text('暂无评论，快来抢沙发吧！', style: TextStyle(fontSize: 14, color: Color(0xFF999999))),
                                      ],
                                    ),
                                  ),
                                )
                              else
                                ...List.generate(_comments.length, (index) {
                                  final comment = _comments[index];
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: _buildCommentItem(
                                      comment['avatar'],
                                      comment['userName'],
                                      comment['content'],
                                      comment['time'],
                                      comment['likeCount'],
                                      comment['isLiked'],
                                      index,
                                    ),
                                  );
                                }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 90), // 为底部评论输入框留出空间
                      ],
                    ),
                  ),
                ),
                // 底部评论输入框
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: const BoxDecoration(
                    border: Border(top: BorderSide(color: Color(0xFFF0F0F0))),
                    color: Colors.white,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5F5F5),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: TextField(
                            controller: _commentController,
                            focusNode: _commentFocusNode,
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: '写下你的评论...',
                              hintStyle: const TextStyle(color: Color(0xFF999999)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () async {
                          if (_commentController.text.isNotEmpty) {
                            // 发送评论
                            final newComment = {
                              'avatar': 'https://picsum.photos/200/200?random=${DateTime.now().millisecondsSinceEpoch}',
                              'userName': '我',
                              'content': _commentController.text,
                              'time': '刚刚',
                              'likeCount': 0,
                              'isLiked': false,
                            };
                            
                            // 保存到Firebase
                            if (_currentDynamicData['id'] != null) {
                              await FirebaseService.addComment(_currentDynamicData['id'], newComment);
                              
                              setState(() {
                                _comments.insert(0, newComment);
                              });
                              _commentController.clear();
                              
                              // 更新DynamicProvider中的评论数
                              int newCommentCount = (_currentDynamicData['commentCount'] ?? 0) + 1;
                              dynamicProvider.updateDynamic(_currentDynamicData['id'], {
                                'commentCount': newCommentCount
                              });
                              
                              // 显示发送成功提示
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('评论发送成功'),
                                  duration: Duration(seconds: 1),
                                ),
                              );
                            }
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFFFF6B81),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text('发送'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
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

  Widget _buildCommentItem(dynamic avatarUrl, dynamic userName, dynamic content, dynamic time, dynamic likeCount, dynamic isLiked, int index) {
    // 为可能为 null 的值提供默认值
    String safeAvatarUrl = avatarUrl ?? 'https://picsum.photos/200/200?random=default';
    String safeUserName = userName ?? '匿名用户';
    String safeContent = content ?? '';
    String safeTime = time ?? '未知时间';
    int safeLikeCount = likeCount ?? 0;
    bool safeIsLiked = isLiked ?? false;
    
    return Container(
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(safeAvatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(safeUserName, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Color(0xFF333333))),
                    Text(safeTime, style: TextStyle(fontSize: 10, color: Color(0xFF999999))),
                  ],
                ),
                const SizedBox(height: 4),
                Text(safeContent, style: TextStyle(fontSize: 14, color: Color(0xFF666666))),
                const SizedBox(height: 8),
                Row(
                  children: [
                    GestureDetector(
                      onTap: () async {
                        // 点赞评论
                        if (_currentDynamicData['id'] != null && _comments[index]['id'] != null) {
                          bool currentLiked = _comments[index]['isLiked'] ?? false;
                          int currentLikeCount = _comments[index]['likeCount'] ?? 0;
                          
                          if (currentLiked) {
                            // 取消点赞
                            await FirebaseService.unlikeComment(
                              _currentDynamicData['id'],
                              _comments[index]['id'],
                              'current_user_id' // 这里应该使用真实的用户ID
                            );
                          } else {
                            // 点赞
                            await FirebaseService.likeComment(
                              _currentDynamicData['id'],
                              _comments[index]['id'],
                              'current_user_id' // 这里应该使用真实的用户ID
                            );
                          }
                          
                          setState(() {
                            _comments[index]['isLiked'] = !currentLiked;
                            _comments[index]['likeCount'] = currentLiked ? currentLikeCount - 1 : currentLikeCount + 1;
                          });
                        }
                      },
                      child: Row(
                        children: [
                          Icon(
                            safeIsLiked ? FontAwesomeIcons.solidHeart.asIconData : FontAwesomeIcons.heart.asIconData,
                            size: 12,
                            color: safeIsLiked ? Color(0xFFFF3B30) : Color(0xFF999999),
                          ),
                          const SizedBox(width: 4),
                          Text('$safeLikeCount', style: TextStyle(fontSize: 12, color: safeIsLiked ? Color(0xFFFF3B30) : Color(0xFF999999))),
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
}