import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:pet_social_app/utils/colors.dart';
import 'package:pet_social_app/utils/extensions.dart';

class DynamicCard extends StatefulWidget {
  final Map<String, dynamic> dynamicData;
  final Function(bool, int)? onLike;
  final Function(bool)? onCollect;

  const DynamicCard({super.key, required this.dynamicData, this.onLike, this.onCollect});

  @override
  _DynamicCardState createState() => _DynamicCardState();
}

class _DynamicCardState extends State<DynamicCard> {
  bool _isLiked = false;
  bool _isCollected = false;
  int _likeCount = 0;
  double _likeScale = 1.0;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.dynamicData['likeCount'] ?? 0;
    _isLiked = widget.dynamicData['isLiked'] ?? false;
    _isCollected = widget.dynamicData['isCollected'] ?? false;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likeCount += _isLiked ? 1 : -1;
      if (widget.onLike != null) {
        widget.onLike!(_isLiked, _likeCount);
      }
      _likeScale = 1.3;
      Future.delayed(Duration(milliseconds: 100), () {
        setState(() {
          _likeScale = 1.0;
        });
      });
    });
  }

  void _toggleCollect() {
    setState(() {
      _isCollected = !_isCollected;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isCollected ? '收藏成功' : '取消收藏'),
          duration: Duration(seconds: 1),
        ),
      );
      if (widget.onCollect != null) {
        widget.onCollect!(_isCollected);
      }
    });
  }

  void _shareDynamic() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('分享成功'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/dynamic/detail', arguments: {'dynamicData': widget.dynamicData});
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 发布者信息
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(widget.dynamicData['avatar']),
                    radius: 24,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.dynamicData['username'],
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: AppColors.textPrimary,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        if (widget.dynamicData['petType'] != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: widget.dynamicData['petTypeColor'] ?? AppColors.primaryLight,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              widget.dynamicData['petType'],
                              style: TextStyle(
                                fontSize: 12,
                                color: widget.dynamicData['petTypeTextColor'] ?? AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 动态内容
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.dynamicData['content'],
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                ),
              ),
            ),

            // 图片
            if (widget.dynamicData['images'] != null)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    widget.dynamicData['images'][0],
                    width: double.infinity,
                    fit: BoxFit.cover,
                    height: 240,
                  ),
                ),
              ),

            // 互动栏
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.borderLight)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: _toggleLike,
                    child: Row(
                      children: [
                        AnimatedScale(
                          scale: _likeScale,
                          duration: Duration(milliseconds: 100),
                          child: Icon(
                            (_isLiked ? FontAwesomeIcons.solidHeart : FontAwesomeIcons.heart).asIconData,
                            size: 18,
                            color: _isLiked ? AppColors.danger : AppColors.textTertiary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$_likeCount',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/dynamic/detail', arguments: {'dynamicData': widget.dynamicData});
                    },
                    child: Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.comment.asIconData,
                          size: 18,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${widget.dynamicData['commentCount']}',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: _toggleCollect,
                    child: Row(
                      children: [
                        Icon(
                          (_isCollected ? FontAwesomeIcons.solidStar : FontAwesomeIcons.star).asIconData,
                          size: 18,
                          color: _isCollected ? AppColors.warning : AppColors.textTertiary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '收藏',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: _shareDynamic,
                    child: Row(
                      children: [
                        Icon(
                          FontAwesomeIcons.shareAlt.asIconData,
                          size: 18,
                          color: AppColors.textTertiary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '分享',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 14,
                          ),
                        ),
                      ],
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
}

class DynamicList extends StatefulWidget {
  const DynamicList({super.key});

  @override
  _DynamicListState createState() => _DynamicListState();
}

class _DynamicListState extends State<DynamicList> {
  List<Map<String, dynamic>> _dynamics = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDynamics();
  }

  Future<void> _loadDynamics() async {
    await Future.delayed(Duration(seconds: 1));

    final List<Map<String, dynamic>> dynamics = [
      {
        'id': '1',
        'avatar': 'https://picsum.photos/id/1027/200/200',
        'username': '猫咪爱好者',
        'petType': '布偶猫',
        'petTypeColor': Colors.blue.shade100,
        'petTypeTextColor': Colors.blue.shade500,
        'content': '我家布偶猫太黏人了，走到哪跟到哪，你们的猫咪也是这样吗？',
        'images': [
          'https://picsum.photos/id/40/400/300',
        ],
        'likeCount': 128,
        'commentCount': 32,
        'isLiked': false,
        'isCollected': false,
      },
      {
        'id': '2',
        'avatar': 'https://picsum.photos/id/1074/200/200',
        'username': '狗狗达人',
        'petType': '金毛',
        'petTypeColor': const Color(0xFFF5F5DC),
        'petTypeTextColor': const Color(0xFF8B4513),
        'content': '今天带金毛去公园，它玩得可开心了，跑了整整两个小时！',
        'images': [
          'https://picsum.photos/id/1025/400/300',
        ],
        'likeCount': 89,
        'commentCount': 15,
        'isLiked': false,
        'isCollected': false,
      },
    ];

    setState(() {
      _dynamics = dynamics;
      _isLoading = false;
    });
  }

  void _addDynamic(Map<String, dynamic> newDynamic) {
    setState(() {
      _dynamics.insert(0, newDynamic);
    });
  }

  void _updateDynamic(String id, Map<String, dynamic> updates) {
    setState(() {
      int index = _dynamics.indexWhere((dynamic) => dynamic['id'] == id);
      if (index != -1) {
        _dynamics[index].addAll(updates);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Center(child: CircularProgressIndicator());
    }

    return Column(
      children: _dynamics.map((dynamicData) => DynamicCard(
        dynamicData: dynamicData,
        onLike: (isLiked, likeCount) {
          _updateDynamic(dynamicData['id'], {'isLiked': isLiked, 'likeCount': likeCount});
        },
        onCollect: (isCollected) {
          _updateDynamic(dynamicData['id'], {'isCollected': isCollected});
        },
      )).toList(),
    );
  }
}
