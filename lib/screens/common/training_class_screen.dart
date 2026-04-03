import 'package:flutter/material.dart';

class TrainingClassScreen extends StatelessWidget {
  const TrainingClassScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  child: Text('宠训课堂', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(width: 48), // 为了让标题居中
            ],
          ),
        ),
        // 内容
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // 课程分类
                Container(
                  padding: EdgeInsets.all(15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildCourseCategory('狗狗训练'),
                      _buildCourseCategory('猫咪训练'),
                      _buildCourseCategory('其他宠物'),
                    ],
                  ),
                ),
                // 推荐课程
                Container(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('推荐课程', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 15),
                      Column(
                        children: List.generate(3, (index) => _buildCourseItem(index)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCourseCategory(String title) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(title, style: TextStyle(color: Colors.blue, fontSize: 14)),
    );
  }

  Widget _buildCourseItem(int index) {
    List<String> titles = [
      '狗狗基础 obedience 训练',
      '猫咪行为纠正训练',
      '宠物社交技能训练',
    ];
    List<String> teachers = ['王教练', '李老师', '张教授'];
    List<String> prices = ['¥299', '¥399', '¥499'];
    
    return Container(
      padding: EdgeInsets.all(15),
      margin: EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            spreadRadius: 1,
            blurRadius: 3,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 120,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(
                image: NetworkImage('https://picsum.photos/300/200?random=70$index'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titles[index], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                SizedBox(height: 5),
                Text('讲师: ${teachers[index]}', style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 5),
                Text('课时: 10课时', style: TextStyle(fontSize: 12, color: Colors.grey)),
                SizedBox(height: 5),
                Text(prices[index], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.red)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}