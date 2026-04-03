import 'package:flutter/material.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({super.key});

  @override
  _EncyclopediaScreenState createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  List<Category> categories = [
    Category(
      name: '犬类',
      expanded: false,
      subcategories: ['大型犬', '中型犬', '小型犬', '犬类健康', '犬类训练'],
    ),
    Category(
      name: '猫类',
      expanded: false,
      subcategories: ['长毛猫', '短毛猫', '猫类健康', '猫类行为', '猫类饮食'],
    ),
    Category(
      name: '其他宠物',
      expanded: false,
      subcategories: ['兔子', '仓鼠', '鸟类', '鱼类', '爬行动物'],
    ),
    Category(
      name: '喂养',
      expanded: false,
      subcategories: ['营养搭配', '喂食指南', '零食选择', '特殊时期饮食', '自制宠物食品'],
    ),
    Category(
      name: '疾病',
      expanded: false,
      subcategories: ['常见疾病', '预防措施', '治疗方法', '紧急处理', '疫苗接种'],
    ),
    Category(
      name: '训练',
      expanded: false,
      subcategories: ['基础训练', '行为纠正', '技能训练', '社会化训练', ' obedience training'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // 顶部标题栏
          Container(
            padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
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
                    child: Text('养宠百科', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                Container(
                  width: 200,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '搜索知识',
                      border: InputBorder.none,
                      prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    ),
                    onTap: () {
                      Navigator.pushNamed(context, '/search', arguments: {'category': '知识'});
                    },
                  ),
                ),
              ],
            ),
          ),
          // 内容
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 分类导航
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('分类导航', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Column(
                          children: categories.map((category) => _buildCategoryItem(category)).toList(),
                        ),
                      ],
                    ),
                  ),
                  
                  // 推荐知识
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('推荐知识', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(3, (index) => _buildRecommendedKnowledgeCard(context, index)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // 知识列表
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('知识列表', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Column(
                          children: List.generate(5, (index) => _buildKnowledgeItem(context, index)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // 底部AI问诊按钮
          Container(
            height: 56,
            margin: EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/ai_health');
              },
              child: Text('AI 健康问诊', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryItem(Category category) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              category.expanded = !category.expanded;
            });
          },
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(category.name, style: TextStyle(fontSize: 16)),
                Icon(category.expanded ? Icons.expand_less : Icons.expand_more),
              ],
            ),
          ),
        ),
        if (category.expanded)
          Column(
            children: category.subcategories.map((subcategory) => 
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                child: Text(subcategory, style: TextStyle(fontSize: 14, color: Colors.grey)),
              )
            ).toList(),
          ),
        Divider(height: 1, color: Colors.grey.shade200),
      ],
    );
  }

  Widget _buildRecommendedKnowledgeCard(BuildContext context, int index) {
    List<String> titles = [
      '春季宠物过敏预防指南',
      '狗狗日常护理注意事项',
      '猫咪饮食营养搭配',
    ];
    
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/knowledge_detail', arguments: {'knowledgeId': 'knowledge_$index'});
      },
      child: Container(
        margin: EdgeInsets.only(right: 12),
        width: 200,
        height: 120,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          image: DecorationImage(
            image: NetworkImage('https://picsum.photos/400/240?random=40$index'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.transparent, Colors.black.withOpacity(0.6)],
            ),
          ),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Text(titles[index], style: TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildKnowledgeItem(BuildContext context, int index) {
    List<String> titles = [
      '春季宠物过敏预防指南',
      '狗狗日常护理注意事项',
      '猫咪饮食营养搭配',
      '宠物训练技巧分享',
      '常见宠物疾病及治疗',
    ];
    List<String> categories = ['犬类', '犬类', '猫类', '训练', '疾病'];
    
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, '/knowledge_detail', arguments: {'knowledgeId': 'knowledge_$index'});
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(titles[index], style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('宠物健康专家分享的实用知识，帮助你更好地照顾你的宠物', style: TextStyle(fontSize: 12, color: Colors.grey)),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(categories[index], style: TextStyle(fontSize: 12, color: Colors.blue)),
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

class Category {
  String name;
  bool expanded;
  List<String> subcategories;

  Category({required this.name, required this.expanded, required this.subcategories});
}