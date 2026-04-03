import 'package:flutter/material.dart';

class PetDetailScreen extends StatefulWidget {
  final String? petId;

  const PetDetailScreen({super.key, this.petId});

  @override
  _PetDetailScreenState createState() => _PetDetailScreenState();
}

class _PetDetailScreenState extends State<PetDetailScreen> {
  late Map<String, dynamic> petData;

  @override
  void initState() {
    super.initState();
    // 根据宠物ID获取宠物数据
    _loadPetData();
  }

  void _loadPetData() {
    // 模拟宠物数据
    if (widget.petId == '1') {
      petData = {
        'name': '旺财',
        'type': '金毛',
        'age': '2岁',
        'gender': '公',
        'breed': '金毛巡回猎犬',
        'birthday': '2024-01-01',
        'weight': '25kg',
        'height': '60cm',
        'avatar': 'https://picsum.photos/200/200?random=2',
        'description': '旺财是一只非常温顺的金毛，喜欢和人互动，特别喜欢玩球。',
        'vaccines': [
          {'name': '狂犬疫苗', 'date': '2024-03-01'},
          {'name': '犬瘟热疫苗', 'date': '2024-03-01'},
          {'name': '细小病毒疫苗', 'date': '2024-03-01'},
        ],
        'medicalRecords': [
          {'date': '2024-02-15', 'content': '常规体检，一切正常'},
          {'date': '2023-12-10', 'content': '打疫苗'},
        ],
      };
    } else {
      petData = {
        'name': '咪咪',
        'type': '布偶猫',
        'age': '1岁',
        'gender': '母',
        'breed': '布偶猫',
        'birthday': '2024-06-01',
        'weight': '4kg',
        'height': '30cm',
        'avatar': 'https://picsum.photos/200/200?random=3',
        'description': '咪咪是一只非常粘人的布偶猫，喜欢撒娇，特别喜欢晒太阳。',
        'vaccines': [
          {'name': '狂犬疫苗', 'date': '2024-07-01'},
          {'name': '猫瘟疫苗', 'date': '2024-07-01'},
          {'name': '猫鼻支疫苗', 'date': '2024-07-01'},
        ],
        'medicalRecords': [
          {'date': '2024-08-15', 'content': '常规体检，一切正常'},
          {'date': '2024-07-10', 'content': '打疫苗'},
        ],
      };
    }
  }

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
                    child: Text('宠物档案', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.edit),
                  onPressed: () {
                    // 跳转到宠物编辑页
                  },
                ),
              ],
            ),
          ),
          // 宠物信息
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  // 宠物头像和基本信息
                  Container(
                    padding: EdgeInsets.all(20),
                    color: Colors.white,
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundImage: NetworkImage(petData['avatar']),
                        ),
                        SizedBox(height: 16),
                        Text(petData['name'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text('${petData['type']} · ${petData['age']} · ${petData['gender']}', style: TextStyle(fontSize: 14, color: Colors.grey)),
                      ],
                    ),
                  ),
                  // 详细信息
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('基本信息', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        _buildInfoRow('品种', petData['breed']),
                        _buildInfoRow('生日', petData['birthday']),
                        _buildInfoRow('体重', petData['weight']),
                        _buildInfoRow('身高', petData['height']),
                      ],
                    ),
                  ),
                  // 疫苗记录
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('疫苗记录', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        ...petData['vaccines'].map<Widget>((vaccine) {
                          return _buildVaccineItem(vaccine['name'], vaccine['date']);
                        }).toList(),
                      ],
                    ),
                  ),
                  // 医疗记录
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('医疗记录', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        ...petData['medicalRecords'].map<Widget>((record) {
                          return _buildMedicalRecordItem(record['date'], record['content']);
                        }).toList(),
                      ],
                    ),
                  ),
                  // 宠物描述
                  Container(
                    margin: EdgeInsets.only(top: 10),
                    padding: EdgeInsets.all(16),
                    color: Colors.white,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('宠物描述', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        SizedBox(height: 16),
                        Text(petData['description'], style: TextStyle(fontSize: 14, height: 1.5)),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            width: 80,
            child: Text(label, style: TextStyle(fontSize: 14, color: Colors.grey)),
          ),
          Expanded(
            child: Text(value, style: TextStyle(fontSize: 14)),
          ),
        ],
      ),
    );
  }

  Widget _buildVaccineItem(String name, String date) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: TextStyle(fontSize: 14)),
          Text(date, style: TextStyle(fontSize: 14, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildMedicalRecordItem(String date, String content) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(date, style: TextStyle(fontSize: 14, color: Colors.grey)),
          SizedBox(height: 4),
          Text(content, style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
